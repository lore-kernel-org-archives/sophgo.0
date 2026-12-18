Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615237;
	b=W+29dDHFFR+9fuOpdE5FLygL46R5SCNIHs0+sNb4F7M6MNH+eb4YKEPYDt7Oand4AQir
	 NbnMKuaOf788R3y+uKnsuzafNT+QnhcFbT1RDYsypjfJZ7k3OR/soGIKnDmo3S5FiE0dy
	 7lzonTAtr1tlxkBeSDZnG8W7wwNEIp5gmrsUzOvuPHoXrkDBYxptBGl+Mdw6ac3R4V+Aa
	 ZmQwbKSax8QM8OVS9BzeqAJ8+SllfOwcfHIUExUqVGKFQjochGGuqIHw33lR1ggn1tF8w
	 WZ0pptsAoxqkJ0vuXqbNUY8YZUkcyV/So+gzf3dsdcGKDkF8jZXk++W9HJfwP8vRi3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
	b=KzqeeMlnox1FgHtn/65OXxFAjdijIaLyEYuExf/kludzNLb1aQnXL71pESaYSQRqBYoB
	 Gg0k+l8umX0Wb4muDDnAbub8NhGWSqu50SB9u4suw+FhZ0nfBNi/+oQAcnfZd/AuQjRbQ
	 Zr8EbBCUNEgLpE17lK5UFzh1aYk07xlpmfKGZV9bM/jV+1rDlJzz0k/lM2Fmre2ZpQdJy
	 VDAtLUFFcloAJpLIugWG7jFU+hZMksMzL/uW9OoIFUa4a+q7dCdDpg8/QmrXWPV2eNc7b
	 vZGr5u9mcWa/DnMItuGsUvr8iORSi+kciDo1nE+Se6nxutKEwPb9KVpX+bnf/E9PDnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0rmbUkC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99FD606A32E
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 17:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99FD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0rmbUkC
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b02cd1853cso2013611fa.2
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 09:33:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615235; cv=none;
        d=google.com; s=arc-20260327;
        b=RemcSWfzq1DXIKME0waR6/ZOKR+rAGnMfqdBbMVnTqt2Ec1JiUA4/8VlkC9XYozdMg
         48W594jxuJ37IiCLZcinxSbn/YucAqwR/xTkXFue/n5c7D8pmpItWdwNtG5Lde3AXCmq
         T36zW2IUV/4oIqfbMZ8qyipx2BwY1igd9sBHd9rIUyObb69PO7cskmdm/gVEgCK5RCNn
         p/aApgBvQl9e2xYIv9SbxlrCkaWhsE4uG2B+SFjGGSCD2br2A6G1enIXDhp7nSSXaRke
         xv7z++yQcsUGJH2cbOI660ziwA1OEj2T4seGNO4CWG8zGWVBp9J029re0V8/ZqPNW4cC
         TJOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        fh=agFFahwYRu5ix++BvoaOL8rgx5C5Y1q1gb79a6Nd5vY=;
        b=srJnEsfkCPbsxCmwwjmKIriv8lBT+oDmHH0nK2gcDOUWStfGURN7dnupWw/4nQOghu
         iG6F3BLwhIYB/IJe9QNhO7h9/0/15Kl0sd4mAtqmCrm+t8hKcRzK9SV5B7oWBf1Kd+Dv
         OeCJ7tsLGLRbJxi/G+dk4lrIkhkTgOev+kJeI48QCj9t7yUhmkvZjiRunTQIdhCmjizy
         pAjUNOEqnCS0lt4f/MwaBzcFhRwG8ETsV5iyninH/bbyD8nwtx+C+DVWsYLTF43sAkMn
         qYdowVnD0WGnxeRvQYUAEYEEbYhpgGth6Pnm8B0s4fzPdM+iuRB6FoNoG/Zoea+BN1Yp
         CIHQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615235; x=1798220035; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        b=a0rmbUkCsTKH9CPiCZEsrgtSDyWB1bm8kMMIelwxMjWgbjyA3UpUQVRo/oV1FlWECa
         sb8X38TmhdnVT7MAQRNAls7n7EpO307OMHRm144t85wl1fFJThpHKD2o48a5UkGA/70z
         sjp+E1zshBOKRRuFjEJ7P0Wwri+4TgItGs0JnGFdFew6a9ef5oDO5H3E036mrgaLdPzr
         fqUcu6uehR7IOXo0PRgoE7huencgNAT5FrZf4aq+ChpDt7rstLR1yhjZNgUFZYdRNPvd
         P+1moRtveBB6sAorEwAlBktdnZBhsEbnXpWZ7AekQ3XnHbMEzW+Si9mCNd3aN6cUq4HM
         Zs0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615235; x=1798220035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        b=j5phAaygL2x/tvl9FnQcjdD7obOzpqO7Z6d9zag3LwFzDrQnMfzMc/frqkzqka1mrx
         uCJCUCS654EZfOoTaEa8j0oXETl6k6IqbsKyFgyDYxaJ8inZcugFaYc2hDwKxn/OuS7A
         zMPqSjO3RcOEm2cdp5JOXzg6i7qoNK1F8WnYk4nFJb6iZ23CgPdo79ZPCPJJUp1vq3t3
         ZOXOZVjGpcW1aXo4rMFOh8uITUevws84jV69ADlzZL1jiJaLadGi1ZHdJbYoUq4Wshyk
         GSf4DwnsUe9JiweRQajZjL8XVE3bh9SUBAAm0yXIXEWQP9iVUdJqlqjXQGL8Drr3p4bu
         U38A==
X-Forwarded-Encrypted: i=1; AL+hErE+8iLTdkrPogksPtMf/3pNxTcoujuo5TZIb4weJOi8NqGJNHiduXWYhHPwcdhR063sKeq4aj0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEXVFcbBCuO8ULEShvPIzTTbGphVHtM7CBpi2YbrfeBNVo6wgkm
	jiH8KPMjX0l/5yPf7FCT/cCuss+typACGay6o718i9csAmYVH0thHqdYleCKJjrokxWZG/zrfbf
	muw8Q7xX0FjoB2z4hKOBypuk67VZHvufDQuw0
X-Gm-Gg: AZFdTZcnrMxgtusMHjOzrk1F/S8YOMoDVM1VrEBGuMmXJg41z7URIhnviy6sOLUgjHS
	mUt6pVxjp+08v6I2/6pRareojtc/gpCf5FNTwkvBH8KlGDw6uNfnWMgxTn8s98eLdf+OwnBWJ7k
	rOezGOJXX+klc+zhYmvoK9Lm3mQzRXgNqLimxEazLs/2M4gJOwNQKQx2sQFsVTjNV1j2lgz4fiB
	av2veAFF+wRpZpyP5hc9XW1JXYmIgZ/jwXx+QFq5ph1LugAEMhuCbZZ+zCCiqVfDT+VjBxVEraD
	ckCbo5N/UnmU9aeS/g9zh0JZ+vFkqsweOKmkdxonQBBFYjXiOEHjsmXWbRAKP6rUPhkhaJ52jLf
	U/7QLV0qU7kCfmcWgZXvUcI7m1U2AP9+UU45hIF5gXP5OIvc6fq/JnFtzwSHyInzumj3zD5uadX
	mTjvg7MlNnJrItNkxlldqFEdnmigPlTvHee85riX0edA==
X-Received: by 2002:a05:6512:3b94:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c55ac4f6e4mr1840082e87.2.1797615234580; Fri, 18 Dec 2026
 09:33:54 -0800 (PST)
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205130225.341741-1-vadim@yuzi.co>
In-Reply-To: <20261205130225.341741-1-vadim@yuzi.co>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Sat, 19 Dec 2026 01:33:43 +0800
X-Gm-Features: Aa3M54puQPoD6Z2zrOmv1YyuExwm_OEY8mm3pANqyoc-TDc7PWstpDqCmxkoIHU
Message-ID: <CAKspUhLtEVZEYwJosKGnm1j0MvpGfaDtQLDE0hpRs2vr_hBtYA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] usb: dwc2: gadget: descriptor DMA fixes for BNA,
 found on Sophgo SG2002
To: Vadim Yuzifovich <vadim@yuzi.co>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, inochiama@gmail.com, 
	sophgo@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 05, 2026, Vadim Yuzifovich wrote:
> v4 has not been run there; Chen-Yu, a run of v4 would be welcome.

Since patch 1 will be split for the next version, I will run that one
on the Duo 256M with the same setup as v2, plus v3 patch 3, and reply
with the results.

I am short on time in the next few weeks, so that will probably not be
before late January. Please do not wait for me; I will test whatever
version is current by then.

Regards,
Chen-Yu
