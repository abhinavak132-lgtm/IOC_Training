const form = document.querySelector('#course-form');
const titleInput = document.querySelector('#course-title');
const instructorInput = document.querySelector('#instructor');
const descriptionInput = document.querySelector('#description');
const formHeading = document.querySelector('#form-heading');
const saveButton = document.querySelector('#save-course');
const cancelButton = document.querySelector('#cancel-edit');
const list = document.querySelector('#course-list');
const count = document.querySelector('#course-count');
const emptyState = document.querySelector('#empty-state');
const statusMessage = document.querySelector('#status');
const rowTemplate = document.querySelector('#course-row');

let courses = [];
let editingId = null;

async function request(path = '', options) {
    const response = await fetch(`api/courses${path}`, options);
    if (!response.ok) {
        throw new Error(response.status === 404 ? 'This course could not be found.' : 'The request could not be completed.');
    }
    return response.status === 204 ? undefined : response.json();
}

function showStatus(message, isError = false) {
    statusMessage.textContent = message;
    statusMessage.classList.toggle('error', isError);
}

function resetForm() {
    editingId = null;
    form.reset();
    formHeading.textContent = 'Add a course';
    saveButton.textContent = 'Add course';
    cancelButton.hidden = true;
}

function editCourse(course) {
    editingId = course.id;
    titleInput.value = course.title;
    instructorInput.value = course.instructor;
    descriptionInput.value = course.description;
    formHeading.textContent = 'Edit course';
    saveButton.textContent = 'Save changes';
    cancelButton.hidden = false;
    showStatus('');
    titleInput.focus();
}

function renderCourses() {
    list.replaceChildren();
    count.textContent = `${courses.length} ${courses.length === 1 ? 'course' : 'courses'}`;
    count.hidden = false;
    emptyState.textContent = 'No courses yet.';
    emptyState.hidden = courses.length > 0;

    for (const course of courses) {
        const row = rowTemplate.content.cloneNode(true);
        row.querySelector('h3').textContent = course.title;
        row.querySelector('.instructor').textContent = course.instructor;
        const description = row.querySelector('.description');
        description.textContent = course.description;
        description.hidden = !course.description;
        const edit = row.querySelector('.edit');
        const remove = row.querySelector('.delete');
        edit.setAttribute('aria-label', `Edit ${course.title}`);
        remove.setAttribute('aria-label', `Delete ${course.title}`);
        edit.addEventListener('click', () => editCourse(course));
        remove.addEventListener('click', () => deleteCourse(course, remove));
        list.append(row);
    }
}

async function deleteCourse(course, button) {
    if (!window.confirm(`Delete “${course.title}”?`)) return;
    button.disabled = true;
    try {
        await request(`/${course.id}`, { method: 'DELETE' });
        courses = courses.filter(item => item.id !== course.id);
        if (editingId === course.id) resetForm();
        renderCourses();
        showStatus('Course deleted.');
    } catch (error) {
        showStatus(error.message, true);
    } finally {
        button.disabled = false;
    }
}

form.addEventListener('submit', async event => {
    event.preventDefault();
    const course = {
        title: titleInput.value.trim(),
        instructor: instructorInput.value.trim(),
        description: descriptionInput.value.trim()
    };
    if (!course.title || !course.instructor) {
        showStatus('Enter a course title and instructor.', true);
        return;
    }

    const id = editingId;
    const isNew = id === null;
    saveButton.disabled = true;
    try {
        const saved = await request(isNew ? '' : `/${id}`, {
            method: isNew ? 'POST' : 'PUT',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(course)
        });
        courses = isNew ? [...courses, saved] : courses.map(item => item.id === id ? saved : item);
        resetForm();
        renderCourses();
        showStatus(isNew ? 'Course added.' : 'Course updated.');
    } catch (error) {
        showStatus(error.message, true);
    } finally {
        saveButton.disabled = false;
    }
});

cancelButton.addEventListener('click', () => {
    resetForm();
    titleInput.focus();
});

async function loadCourses() {
    saveButton.disabled = true;
    try {
        courses = await request();
        renderCourses();
    } catch {
        emptyState.textContent = 'Could not load courses. Refresh the page to try again.';
    } finally {
        saveButton.disabled = false;
    }
}

loadCourses();
