package com.model;

public class RecipesModel 
{
private int userid,recipesid;
private String title,content,tag,image,category;
public String getImage() {
	return image;
}
public String getCategory() {
	return category;
}
public void setCategory(String category) {
	this.category = category;
}
public void setImage(String image) {
	this.image = image;
}
public int getUserid() {
	return userid;
}
public void setUserid(int userid) {
	this.userid = userid;
}
public int getRecipesid() {
	return recipesid;
}
public void setRecipesid(int recipesid) {
	this.recipesid = recipesid;
}
public String getTitle() {
	return title;
}
public void setTitle(String title) {
	this.title = title;
}
public String getContent() {
	return content;
}
public void setContent(String content) {
	this.content = content;
}
public String getTag() {
	return tag;
}
public void setTag(String tag) {
	this.tag = tag;
}


}
