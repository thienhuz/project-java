<%@taglib uri ="http://java.sun.com/jsp/jstl/core" prefix = "c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<c:if test="${keyword != null && keyword != ''}">
    <section>
        <div class="container my-5">
            <header class="mb-4">
                <h3>Kết quả tìm kiếm cho: "${keyword}"</h3>
            </header>
            
            <div class="menu-grid"> 
                <c:choose>
                    <c:when test="${!empty listProduct}">
                        <c:forEach items = "${listProduct}" var="p">
                            <c:if test = "${p.isStatus()==true}">
                                <div class="menu-item"> 
                                    <img src="Assets/images/${p.getImage()}"
                                        alt="${p.getName()}" class="menu-item-image">
                                    <div class="menu-item-content">
                                        <h3>${p.getName()}</h3>
                                        <p>${p.getDescription()}</p>
                                        <div class="price">${p.getPrice()}"</div>
                                        <a href="
                                            <c:if test="${user==null}">login</c:if>
                                            <c:if test="${user!=null}">home?id_product=${p.id}</c:if>
                                        " class="ingredients-btn">Add to cart</a>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <p>Không tìm thấy sản phẩm nào phù hợp với từ khóa "${keyword}".</p>
                    </c:otherwise>
                </c:choose>
            </div> 
        </div>
    </section>
</c:if>
<c:if test="${keyword == null || keyword == ''}">
    <c:if test="${id_category == null}">
        <c:forEach items = "${listCategory}" var="c">
            <section>
                <div class="container my-5">
                    <header class="mb-4">
                        
                    <h3>${c.getName()}</h3>
                    </header>
                    
                    <div class="menu-grid"> 
                        <c:forEach items = "${listProduct}" var="p">
          
                            <c:if test = "${c.getId() == p.getId_category() && p.isStatus()==true}">
                                
                                <div class="menu-item"> 
         
                                <img src="Assets/images/${p.getImage()}"
                    alt="Truffle Risotto" class="menu-item-image">
                                    <div class="menu-item-content">
             
                                <h3>${p.getName()}</h3>
                                        <p>${p.getDescription()}</p>
                                 
                                <div class="price">${p.getPrice()}"</div>
                                        <a href="
    <c:if test="${user==null}">login</c:if>
    <c:if test="${user!=null}">home?id_product=${p.id}</c:if>
    " class="ingredients-btn">Add to cart</a>
                                  
       
                                    </div>
                                </div>
                          
       
                            </c:if>
                        </c:forEach>            
                    </div> </div>
         
                </section>
        </c:forEach>
    </c:if>
    <c:if test="${id_category != null}">
        <c:forEach items = "${listCategory}" var="c">
            <c:if test="${c.id eq id_category}">
                <section>
                    <div class="container my-5">
                        
                    <header class="mb-4">
                        
                            <h3>${c.getName()}</h3>
                        </header>
                        <div class="menu-grid">
           
                            <c:forEach items = "${listProduct}" var="p">
                                <c:if test = "${c.getId() == p.getId_category() && p.isStatus()==true}">
                                    
    
                                 <div class="menu-item">
                                    <img src="Assets/images/${p.getImage()}"
                    alt="Truffle Risotto" class="menu-item-image">
       
                              <div class="menu-item-content">
                                        <h3>${p.getName()}</h3>
                              
                           <p>${p.getDescription()}</p>
                                        <div class="price">${p.getPrice()}"</div>
                                        <a href="
    <c:if test="${user==null}">login</c:if>
   
  <c:if test="${user!=null}">home?id_product=${p.id}</c:if>
    " class="ingredients-btn">Add to cart</a>
                                        
                                    </div>
               
                  </div>
                                    
                                </c:if>
               
              </c:forEach>            
                        </div>
                    </div>
                </section>
            </c:if>
   
      </c:forEach>
    </c:if>
</c:if>