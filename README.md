# 🐶 Dogbnb - Walk Your Dog

Welcome to **Dogbnb**, a mini Rails application simulating a platform where dogsitters can walk dogs in different cities.  
This project was built as part of The Hacking Project to practice ActiveRecord associations and database modeling.

## 🎯 Learning Objectives

- Model many-to-one and one-to-many relationships in Rails
- Use `references` to connect models via foreign keys
- Create seed data using Faker
- Query a relational database via Rails console

## 🗃️ Models and Relationships

### 🐕 Models

- `Dog`: has a `pet_name`, belongs to a `City`
- `Dogsitter`: has a `first_name`, `last_name`, belongs to a `City`
- `City`: has a `city_name`, contains many `Dogs` and `Dogsitters`
- `Stroll`: connects one `Dog` with one `Dogsitter`

### 🔗 Relationships

- A `City` has many `Dogs` and many `Dogsitters`
- A `Dog` belongs to a `City` and has many `Strolls`
- A `Dogsitter` belongs to a `City` and has many `Strolls`
- A `Stroll` belongs to a single `Dog` and a single `Dogsitter`

## 🛠️ Setup

Clone the repo and run the following commands:

```bash
bundle install
rails db:create
rails db:migrate
rails db:seed