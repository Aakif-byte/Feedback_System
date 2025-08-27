package com.feedback.DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.feedback.model.customer;


//sql_connection
public class customerDAO {
	private String jdbcURL = "jdbc:mysql://localhost:3306/eventplanning?useSSL=false";
	private String jdbcUsername = "root";
	private String jdbcPassword = "62625@iam";

	private static final String INSERT_CUSTOMER_SQL = "INSERT INTO customer" + "  (name, email, phone, message) VALUES "
			+ " (?, ?, ?, ?);";

	private static final String SELECT_CUSTOMER_BY_ID = "select id,name,email,phone,message from customer where id =?";
	private static final String SELECT_ALL_CUSTOMER = "select * from customer";
	private static final String DELETE_CUSTOMER_SQL = "delete from customer where id = ?;";
	private static final String UPDATE_CUSTOMER_SQL = "UPDATE customer SET name = ?,email = ?, phone = ?, message = ? where id =?;";

	public customerDAO() {
	}

	protected Connection getConnection() {
		Connection connection = null;
		try {
			Class.forName("com.mysql.jdbc.Driver");
			connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return connection;
	}
	//insert customer
	public void insertCustomer(customer customer) throws SQLException {
		System.out.println(INSERT_CUSTOMER_SQL);
		// try-with-resource statement will auto close the connection.
		try (Connection connection = getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(INSERT_CUSTOMER_SQL)) {
			preparedStatement.setString(1, customer.getName());
			preparedStatement.setString(2, customer.getEmail());
			preparedStatement.setString(3, customer.getPhone());
			preparedStatement.setString(4, customer.getMessage());
			System.out.println(preparedStatement);
			preparedStatement.executeUpdate();
		} catch (SQLException e) {
			printSQLException(e);
		}
	}

	public customer selectCustomer(int id) {
		customer customer = null;
		// Step 1: Establishing a Connection
		try (Connection connection = getConnection();

				// Step 2:Create a statement using connection object
				PreparedStatement preparedStatement = connection.prepareStatement(SELECT_CUSTOMER_BY_ID);) {
			preparedStatement.setInt(1, id);
			System.out.println(preparedStatement);

			// Step 3: Execute the query or update query
			ResultSet rs = preparedStatement.executeQuery();

			// Step 4: Process the ResultSet object.
			while (rs.next()) {
				String name = rs.getString("name");
				String email = rs.getString("email");
				String phone = rs.getString("phone");
				String message = rs.getString("message");
				customer = new customer(id, name, email, phone, message);
			}
		} catch (SQLException e) {
			printSQLException(e);
		}
		return customer;
	}

	public List<customer> selectAllCustomers() {

		// using try-with-resources to avoid closing resources (boiler plate code)
		List<customer> customer = new ArrayList<>();

		// Step 1: Establishing a Connection
		try (Connection connection = getConnection();

				// Step 2:Create a statement using connection object
				PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_CUSTOMER);) {
			System.out.println(preparedStatement);

			// Step 3: Execute the query or update query
			ResultSet rs = preparedStatement.executeQuery();

			// Step 4: Process the ResultSet object.
			while (rs.next()) {
				int id = rs.getInt("id");
				String name = rs.getString("name");
				String email = rs.getString("email");
				String phone = rs.getString("phone");
				String message = rs.getString("message");
				customer.add(new customer(id, name, email, phone, message));
			}
		} catch (SQLException e) {
			printSQLException(e);
		}
		return customer;
	}

	// delete customer
	public boolean deleteCustomer(int id) throws SQLException {
		boolean rowDeleted;
		try (Connection connection = getConnection();
				PreparedStatement statement = connection.prepareStatement(DELETE_CUSTOMER_SQL);) {
			statement.setInt(1, id);
			rowDeleted = statement.executeUpdate() > 0;
		}
		return rowDeleted;
	}

	// update customer
		public boolean updateCustomer(customer customer) throws SQLException {
	    boolean rowUpdated;
	    try (Connection connection = getConnection();
	         PreparedStatement statement = connection.prepareStatement(UPDATE_CUSTOMER_SQL);) {
	        statement.setString(1, customer.getName());
	        statement.setString(2, customer.getEmail());
	        statement.setString(3, customer.getPhone());
	        statement.setString(4, customer.getMessage());
	        statement.setInt(5, customer.getId()); // Assuming ID is the fifth parameter in your SQL query
	        rowUpdated = statement.executeUpdate() > 0;
	    }
	    return rowUpdated;
	}

	private void printSQLException(SQLException ex) {
		for (Throwable e : ex) {
			if (e instanceof SQLException) {
				e.printStackTrace(System.err);
				System.err.println("SQLState: " + ((SQLException) e).getSQLState());
				System.err.println("Error Code: " + ((SQLException) e).getErrorCode());
				System.err.println("Message: " + e.getMessage());
				Throwable t = ex.getCause();
				while (t != null) {
					System.out.println("Cause: " + t);
					t = t.getCause();
				}
			}
		}
	}

}
