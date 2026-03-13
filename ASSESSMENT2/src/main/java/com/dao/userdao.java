package com.dao;

import java.security.PublicKey;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.UserModel;
import com.util.DBUtil;

public class userdao 
{
	Connection cn=null;
	public int userregistration(UserModel rmodel)
	{
		int x=0;
		cn=new DBUtil().getConnection();
		
		String qry="insert into register(firstname,lastname,email,address,contact,password) values(?,?,?,?,?,?)";
		try {
			PreparedStatement st=cn.prepareStatement(qry);
			st.setString(1,rmodel.getFirstname());
			st.setString(2,rmodel.getLastname());
			st.setString(3,rmodel.getEmail());
			st.setString(4,rmodel.getAddress());
			st.setString(5,rmodel.getContact());
			st.setString(6,rmodel.getPassword());
			
			
			System.out.println("Executing insert for user: " + rmodel.getFirstname() + ", " + rmodel.getEmail());
	        x = st.executeUpdate();
	        System.out.println("executeUpdate returned: " + x);

	    } catch (SQLException e) {
	        System.out.println("SQL Exception: " + e.getMessage());
	        e.printStackTrace();
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try { cn.close(); } catch (Exception e) { e.printStackTrace(); }
	    }
		
		
		return x;
	}
	public UserModel UserLogin(UserModel lmodel)
	{
		UserModel Model=null;
		cn=new DBUtil().getConnection();
		String qry="select * from register where email=? and password=?";
		
		try {
			PreparedStatement st=cn.prepareStatement(qry);
			st.setString(1,lmodel.getEmail());
			st.setString(2,lmodel.getPassword());
			ResultSet rs=st.executeQuery();
			
				if(rs.next()) {
				    Model = new UserModel();
				    Model.setUserid(rs.getInt("userid"));
				    Model.setFirstname(rs.getString("firstname"));
				    Model.setLastname(rs.getString("lastname"));
				    Model.setEmail(rs.getString("email"));
				    Model.setAddress(rs.getString("address"));
				    Model.setContact(rs.getString("contact")); 
				    Model.setPassword(rs.getString("password"));
				   
				}
			cn.close();
		} 
		catch (Exception e) 
		{
			
			e.printStackTrace();
		}
		
		
		return Model;
	
	}
}