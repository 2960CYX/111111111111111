package com.ruoyi.blog.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 博客-文章对象 blog_article
 * 
 * @author CYX
 * @date 2025-10-30
 */
public class BlogArticle extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 文章ID */
    private Long articleId;

    /** 作者ID (关联sys_user) */
    @Excel(name = "作者ID (关联sys_user)")
    private Long userId;

    /** 分类ID (关联blog_category) */
    @Excel(name = "分类ID (关联blog_category)")
    private Long categoryId;

    /** 文章标题 */
    @Excel(name = "文章标题")
    private String title;

    /** URL别名 */
    @Excel(name = "URL别名")
    private String slug;

    /** 文章摘要 */
    @Excel(name = "文章摘要")
    private String summary;

    /** 封面图URL */
    @Excel(name = "封面图URL")
    private String coverImage;

    /** 文章内容 (Markdown或HTML) */
    @Excel(name = "文章内容 (Markdown或HTML)")
    private String content;

    /** 状态 (0=草稿, 1=已发布, 2=私密) */
    @Excel(name = "状态 (0=草稿, 1=已发布, 2=私密)")
    private String status;

    /** 是否置顶 (0=否, 1=是) */
    @Excel(name = "是否置顶 (0=否, 1=是)")
    private String isTop;

    /** 是否允许评论 (0=否, 1=是) */
    @Excel(name = "是否允许评论 (0=否, 1=是)")
    private String isCommentable;

    /** 浏览量 */
    @Excel(name = "浏览量")
    private Long viewCount;

    /** 点赞量 */
    @Excel(name = "点赞量")
    private Long likeCount;

    /** 发布时间 (可用于定时发布) */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "发布时间 (可用于定时发布)", width = 30, dateFormat = "yyyy-MM-dd")
    private Date publishTime;

    /** 删除标志 (0=正常, 2=删除) */
    private String delFlag;

    public void setArticleId(Long articleId) 
    {
        this.articleId = articleId;
    }

    public Long getArticleId() 
    {
        return articleId;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setCategoryId(Long categoryId) 
    {
        this.categoryId = categoryId;
    }

    public Long getCategoryId() 
    {
        return categoryId;
    }

    public void setTitle(String title) 
    {
        this.title = title;
    }

    public String getTitle() 
    {
        return title;
    }

    public void setSlug(String slug) 
    {
        this.slug = slug;
    }

    public String getSlug() 
    {
        return slug;
    }

    public void setSummary(String summary) 
    {
        this.summary = summary;
    }

    public String getSummary() 
    {
        return summary;
    }

    public void setCoverImage(String coverImage) 
    {
        this.coverImage = coverImage;
    }

    public String getCoverImage() 
    {
        return coverImage;
    }

    public void setContent(String content) 
    {
        this.content = content;
    }

    public String getContent() 
    {
        return content;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setIsTop(String isTop) 
    {
        this.isTop = isTop;
    }

    public String getIsTop() 
    {
        return isTop;
    }

    public void setIsCommentable(String isCommentable) 
    {
        this.isCommentable = isCommentable;
    }

    public String getIsCommentable() 
    {
        return isCommentable;
    }

    public void setViewCount(Long viewCount) 
    {
        this.viewCount = viewCount;
    }

    public Long getViewCount() 
    {
        return viewCount;
    }

    public void setLikeCount(Long likeCount) 
    {
        this.likeCount = likeCount;
    }

    public Long getLikeCount() 
    {
        return likeCount;
    }

    public void setPublishTime(Date publishTime) 
    {
        this.publishTime = publishTime;
    }

    public Date getPublishTime() 
    {
        return publishTime;
    }

    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("articleId", getArticleId())
            .append("userId", getUserId())
            .append("categoryId", getCategoryId())
            .append("title", getTitle())
            .append("slug", getSlug())
            .append("summary", getSummary())
            .append("coverImage", getCoverImage())
            .append("content", getContent())
            .append("status", getStatus())
            .append("isTop", getIsTop())
            .append("isCommentable", getIsCommentable())
            .append("viewCount", getViewCount())
            .append("likeCount", getLikeCount())
            .append("publishTime", getPublishTime())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
