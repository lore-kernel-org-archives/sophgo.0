Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078967;
	b=Q4WA1LWmxgYYXEIbdEt9WAyd0HyUee3VAV/yXOP9JT1uLqs//zc2gIxiVwdj6hWCMQl4
	 x5axm/2odOvKC64obJHtQbdsAYxOgBTVnE64Qr/fZ/stXKzOYxmK+mQUUc/SGclKJVZ4M
	 mlKIG7OiWk/E/28tZNwLoA8KYrvs6LL9Vy3kv4iSs0xQ0YEW236YUTqv5P4BI8FjdwZKi
	 xB/Tbkja4skRZA++2WLT8/hWdgIHz7vKR5EMb+MuMyzW42i+5IxpuriHTB6DB4RIi1iW8
	 dFf8fTJzj8VyCCsVbbw168CZ5rqToI3+BjNcvejp2z7G9AAG8QZUBtYIaLWoDl4FfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
	b=ehcoJGCq+6Xm4mdH0nRyAV+Fg23Mn4j8BzR0ADu7sOYJH3WlguGbIOpJQ/osQF+9iCaj
	 dR48CRhxuIapx5XuQ1qX0OYxcO9EXeA4z1+TyTIBK3nPF805mW5vGelczGL8RsztMGM44
	 +jjsgJpedSo1Hq+4ZLfhSmb+GN7QxOzoFN7xfX+4zs570LlzJF6LEWa+jnzhaR+w0Bwfc
	 q13PgOukGOtwzOZkSoe0wW+tPB79kb9wKGdOlH7vqQzPyrq0U92zIOy8TYWaBYEq08fgH
	 0fuFfkeIdXbv5VXHGr/rvVBhdjeIOohzh1cVaPbDjZS1Atig0vq6d58b1OSmi+i9UdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpPf1Ehv;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B457B606A325
	for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 22:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B457B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpPf1Ehv
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cded697ba49so1487641a12.1
        for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 14:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796078966; x=1796683766; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=LpPf1EhvStP/hUQvD4eR1beFir4MMcUsTPpzcjCdXWl40rty32LOwhkmsIPibri6Yo
         sJiizpFLqhsmnsO6FFy07ETho3VwA0UxMXWdGZXiPHZ87TdFa8qivprqEwJH2JqWzHqu
         WLvg4s4qH6LDyxb/PoUQvbQ6b7EBlFBcHEA8GhnZOODuTooqwnt5R82lvqf3J8V9nwhl
         OOeN7k/XeS4Ak1tUXZQBbmjJXDklfUTP3v2Bs3jfqYcRjP2or9QSpWSx3c6EA3/hgFvK
         UkIqeSRVHHfekZpjmlMGI9/95W1z/TIqlNjpCFsYvK50aP+tzz6XVBqlm2oxFUwglV8S
         BUJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078966; x=1796683766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=ADijtH3ZgtD0VkZ03li9sngkHo4iUUrRmL7uqdK+rBCnk0cBfQKS02Zi2neq8R4LDw
         pKFwizmUd5x8Or4XSzEUqOpkjwRwW69PWu3oIim1UoOwanoM8o5lKGdxfl089JlSp/Ao
         9o9Ei0y2fSlxhSSsXd9SG0t3LthMqAj/gTbIMbQZ7NUIauKT6/VZkkoInxuCkeQ+d95a
         YYyPg4QGmrK4Cnmmk6rPD3mTt4jrbetPp0kOlYJubrVb94mvVG7i4WTaWWjBudKaZ/QL
         usJWFThV5Re1LuWWdoZ6L3/6DnIblwQfWQIYkG8yOkpP1OFszRR3aPT33T3eV/YVEQpw
         Vyhg==
X-Forwarded-Encrypted: i=1; AL+hErFHpHRQmtGJHkKY2H4hwVY1zPdjIbATpeI4C0jMY94F/5FtS2KLmfmTjbhoYCd8c50xjCJJock=@lists.linux.dev
X-Gm-Message-State: APuU4Z/jLRJYtfQzh/4fw1vMj+IHEaHhr4ex6nctJzvc6z9eE3z89Qq3
	NQfDAYzXzqduZEnYRTuNU1Bg9QBmVSppOKZN/eSuH9wvs7DE55pVMS5x
X-Gm-Gg: AZFdTZdA4BXlKsCzP9AaJzg+949JnGS05AFWowuBzDNcJ3/s6UnozVipV/iOe3aLaz0
	ajRDYdaJJNEP+ioDmzvZI0jStwvjDCfOG3kgQNTdgRcVVHjFuYrj/BCtgvxoy9bqfMotZHYsKOY
	LLstHw724IDtNnqjAd7BuDC5CyD/V3g60K4TtxEqcQrBWro01qCIY36ZbHt9fLrShiDASzXlgOI
	p/728d3t9QrQzhuUhiy6RjgfxgWjIwQyW8jmtltkxSVoipaUK7pOT7gGyacG9PrVF9Oh3iabgQm
	sknDKJLN58P7uyZggTjnSglo8juOUwEpNrO2+TbK5pGIjKtjAFfxIxG5oDAVS9+4lnE9qhmMBsN
	OkB4Xuo8tGiy2O1GQ6zUGcXoEr5/zAWJHzqg0k2t99BwEhHFhOkhY5op/UxZwKq5R9he+xg3Ely
	tpRQk8RE+Nm2PXx43Nw9nhjW1X5Ga97pMECNlCCncpCrekz8YieRHba5uY8ZQE+MX+Fv6ySUX5Z
	bmPSfhSUhtP5oFE7m3Yt0JxezlSp60xkAjiRHUHoSvofunaJ/MRToBohb+thJwjbs9MufFj8OK/
	4Bu611diRcpHrFWOnVDTT7CCDw==
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b55c8aa5f7mr5993576a91.63.1796078965940;
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm57200007a91.16.2026.11.30.14.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Date: Tue, 1 Dec 2026 06:49:12 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Han Gao <gaohan@iscas.ac.cn>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
	devicetree@vger.kernel.org, sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset
 deassert delay
Message-ID: <aw39YRJIS0Z9AZQQ@inochi.infowork>
References: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>

On Tue, Dec 01, 2026 at 05:21:35AM +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> Fixes: 2c7ef3dc129f ("riscv: dts: sophgo: sg2044: Add ethernet control device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
> Give the YT8531 PHY on SRD3-10 50 ms after reset deassertion so that
> phylib can reliably program its RGMII delays.
> ---
>  arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> index 88ddc8e793f62b4119b2df92ba6357c8e6e75c46..f80e703356e4df13aa1e755f6fc4dcf3984bd832 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> +++ b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> @@ -47,7 +47,7 @@ phy0: phy@0 {
>  			reg = <0>;
>  			reset-gpios = <&porta 28 GPIO_ACTIVE_LOW>;
>  			reset-assert-us = <10000>;
> -			reset-deassert-us = <10000>;
> +			reset-deassert-us = <50000>;
>  			rx-internal-delay-ps = <2050>;
>  		};
>  	};
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261201-srd3-10-phy-reset-5abcc7829d95
> 
> Best regards,
> -- 
> Han Gao <gaohan@iscas.ac.cn>
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

Regards,
Inochi
