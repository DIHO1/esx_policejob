let currentStation = null;

window.addEventListener('message', function(event) {
    if (event.data.action === 'openGarage') {
        currentStation = event.data.station;
        document.getElementById('garage-menu').style.display = 'block';
        populateVehicleList(event.data.vehicles);
    } else if (event.data.action === 'openBossMenu') {
        document.getElementById('boss-menu').style.display = 'block';
        populateEmployeeList(event.data.employees);
    }
});

function populateVehicleList(vehicles) {
    const vehicleList = document.getElementById('vehicle-list');
    vehicleList.innerHTML = '';
    vehicles.forEach(vehicle => {
        const vehicleItem = document.createElement('div');
        vehicleItem.className = 'vehicle-item';
        vehicleItem.textContent = vehicle.label;
        vehicleItem.addEventListener('click', function() {
            fetch(`https://esx_policejob/spawnVehicle`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                },
                body: JSON.stringify({
                    model: vehicle.model,
                    station: currentStation
                })
            }).then(resp => resp.json()).then(resp => console.log(resp));
            closeMenu();
        });
        vehicleList.appendChild(vehicleItem);
    });
}

document.getElementById('close-button').addEventListener('click', function() {
    closeMenu();
});

function closeMenu() {
    document.getElementById('garage-menu').style.display = 'none';
    fetch(`https://esx_policejob/closeMenu`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({})
    }).then(resp => resp.json()).then(resp => console.log(resp));
}

function populateEmployeeList(employees) {
    const employeeList = document.getElementById('employee-list');
    employeeList.innerHTML = '';
    employees.forEach(employee => {
        const employeeItem = document.createElement('div');
        employeeItem.className = 'employee-item';
        employeeItem.innerHTML = `
            <span>${employee.name}</span>
            <div class="employee-actions">
                <button onclick="promoteEmployee('${employee.identifier}')">Promote</button>
                <button onclick="fireEmployee('${employee.identifier}')">Fire</button>
            </div>
        `;
        employeeList.appendChild(employeeItem);
    });
}

function promoteEmployee(identifier) {
    fetch(`https://esx_policejob/promoteEmployee`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({
            identifier: identifier
        })
    }).then(resp => resp.json()).then(resp => console.log(resp));
}

function fireEmployee(identifier) {
    fetch(`https://esx_policejob/fireEmployee`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({
            identifier: identifier
        })
    }).then(resp => resp.json()).then(resp => console.log(resp));
}

document.getElementById('close-boss-button').addEventListener('click', function() {
    closeBossMenu();
});

function closeBossMenu() {
    document.getElementById('boss-menu').style.display = 'none';
    fetch(`https://esx_policejob/closeMenu`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({})
    }).then(resp => resp.json()).then(resp => console.log(resp));
}
