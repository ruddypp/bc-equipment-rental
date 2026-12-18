# Equipment Rental for Business Central

A small Dynamics 365 Business Central extension (AL) for renting equipment to customers and invoicing the rental through a standard sales invoice.

Built as a learning project on a Business Central cloud sandbox (v29, CRONUS USA demo company).

## What it does

| Object | ID | Purpose |
|---|---|---|
| Table `Rental Setup` | 50150 | Number series for rental orders and the revenue G/L account |
| Table `Rental Equipment` | 50151 | Equipment master: daily rate, category, status (Available / Rented / Maintenance) |
| Table `Rental Order Header` | 50152 | Customer, start/end date, rental days, status, total (FlowField) |
| Table `Rental Order Line` | 50153 | Equipment per order, daily rate x days = line amount |
| Enum `Rental Order Status` | 50150 | Open -> Released -> Returned -> Invoiced |
| Enum `Rental Equipment Status` | 50151 | Available / Rented / Maintenance |
| Codeunit `Rental Order Mgt.` | 50150 | Release, Reopen, Return Equipment, Create Sales Invoice |
| Codeunit `Rental Install` | 50151 | On install: creates the `RENTAL` number series (RO00001...), picks an income G/L account, adds 6 sample equipment |
| Pages | 50150-50155 | Setup, Equipment list/card, Rental Order list/document/subform |
| Page extension on `Customer Card` | 50150 | "Rental Orders" navigation action |
| Table `Rental Cue` | 50154 | FlowField counters for the dashboard |
| Page `Rental Activities` | 50156 | Cue tiles: open, out on rent, overdue returns, ready to invoice, invoiced; equipment available / rented / maintenance |
| Page `Rental Active Orders` | 50157 | List part of orders out on rent, overdue end dates in red |
| Role Center `Rental Manager` | 50158 | Dashboard with the two parts above, navigation, and quick create actions |
| Profile `RENTAL MANAGER` | - | Pick it under My Settings > Role to use the dashboard |
| Permission set `RENTAL ADMIN` | 50150 | Full access to the module |

## Business flow

1. **Rental Orders** -> New. Pick a customer, start and end date (both days are charged).
2. Add lines: choose equipment; description, daily rate and days are filled in.
3. **Release**: checks every line and that the equipment is Available, then marks it Rented.
4. **Return Equipment**: equipment goes back to Available.
5. **Create Sales Invoice**: creates a standard sales invoice (G/L account lines, quantity = days, unit price = daily rate) and opens it. Post it the normal way.

Reopen is available while the order is Released, to edit it again.

## Run it

1. Open the folder in VS Code with the **AL Language** extension.
2. Copy `.vscode/launch.example.json` to `.vscode/launch.json` and set `tenant` and `environmentName` to your sandbox.
3. `Ctrl+Shift+P` -> **AL: Download Symbols**, sign in.
4. **F5** to publish. The browser opens on the Rental Manager dashboard.
5. To make it your home page: Settings (gear) > My Settings > Role > **Rental Manager**.
6. Search (Alt+Q) for **Rental Setup** and check the revenue account if the installer could not find one.

## Ideas for next steps

- Availability check across overlapping dates instead of the current status flag
- Rental report (Word/Excel layout)
- API page for the rental orders
- Tests with the AL Test Toolkit
