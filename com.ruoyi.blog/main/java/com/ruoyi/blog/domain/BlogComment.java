package com.ruoyi.blog.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 博客-评论对象 blog_comment
 * 
 * @author CYX
 * @date 2025-10-30
 */
public class BlogComment extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 评论ID */
    private Long commentId;

    /** 文章ID */
    @Excel(name = "文章ID")
    private Long articleId;

    /** 父评论ID (用于评论回复) */
    @Excel(name = "父评论ID (用于评论回复)")
    private Long parentId;

    /** 用户ID (关联sys_user, 可为空) */
    @Excel(name = "用户ID (关联sys_user, 可为空)")
    private Long userId;

    /** 访客昵称 (未登录时) */
    @Excel(name = "访客昵称 (未登录时)")
    private String nickname;

    /** 访客邮箱 (用于 Gravatar 头像) */
    @Excel(name = "访客邮箱 (用于 Gravatar 头像)")
    private String email;

    /** 访客网站 */
    @Excel(name = "访客网站")
    private String website;

    /** 评论内容 */
    @Excel(name = "评论内容")
    private String content;

    /** 状态 (0=待审核, 1=已批准) */
    @Excel(name = "状态 (0=待审核, 1=已批准)")
    private String status;

    /** IP地址 */
    @Excel(name = "IP地址")
    private String ipAddress;

    /** 删除标志 (0=正常, 2=删除) */
    private String delFlag;

    public void setCommentId(Long commentId) 
    {
        this.commentId = commentId;
    }

    public Long getCommentId() 
    {
        return commentId;
    }

    public void setArticleId(Long articleId) 
    {
        this.articleId = articleId;
    }

    public Long getArticleId() 
    {
        return articleId;
    }

    public void setParentId(Long parentId) 
    {
        this.parentId = parentId;
    }

    public Long getParentId() 
    {
        return parentId;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setNickname(String nickname) 
    {
        this.nickname = nickname;
    }

    public String getNickname() 
    {
        return nickname;
    }

    public void setEmail(String email) 
    {
        this.email = email;
    }

    public String getEmail() 
    {
        return email;
    }

    public void setWebsite(String website) 
    {
        this.website = website;
    }

    public String getWebsite() 
    {
        return website;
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

    public void setIpAddress(String ipAddress) 
    {
        this.ipAddress = ipAddress;
    }

    public String getIpAddress() 
    {
        return ipAddress;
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
            .append("commentId", getCommentId())
            .append("articleId", getArticleId())
            .append("parentId", getParentId())
            .append("userId", getUserId())
            .append("nickname", getNickname())
            .append("email", getEmail())
            .append("website", getWebsite())
            .append("content", getContent())
            .append("status", getStatus())
            .append("ipAddress", getIpAddress())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
