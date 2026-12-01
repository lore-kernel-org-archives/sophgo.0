Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107408;
	b=4CvB4oMADFovFSg/rLy8JIDYKEryWtGCoiAY1crDCVgBbovbSh83df+tyPq5iTVm+JBF
	 0Sp43l45EG41npUOCjVCurSmkQo83/U0PI+xlyq75eTlbWIn+3iHYm0ZCP6LrGN/O5855
	 ng4gMU6p17nhj0VqJc5/SEBNunddwNXtf0ZbPSgtFKzK7gUKsb4t5TG0lI4bcsU+lSAiu
	 L6rSvg7HIkh8/U3Cr7iqrAuPQqqb1OlfB5AA4ur3s460IglUIuMYdbRY6x1utBSaXVCKr
	 fjtSHCbK6kkiA2lvqUAGsMz4rpIyDD1wum9DXlOapr/AXcIfSMVGAmy12kRnGVMKO5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
	b=ESELDRafJIPq7xWtauCfIF8t6lYRONRLeOfw2RL9zN+4Bu3DGU8KXi3oUvFJiYGZqlbu
	 NAu0Z7NxvSD5t6vkqu6qZw7bgnvqTCCgkpaLMme56CvaTMP//9NF6bHvPQ7XlT4yIvEb0
	 QRuWfQNpHMwGSMGLWuzpMbkc3xKmStHCLwjM9BuupC1+dMXJ0crIyjnhoWExPh1+bWpWl
	 xGSa+YAHcpDT/uC1BE1TvU63npo7cx+IW4FJQXXkOchoWybTaPu03mBIOs1RFlOYw5D86
	 Z+gJ1K35EdFevvZCmBqbNPAYHGXpEPopffjeQ7w4kQXF4x0GJg9iqzVxZ4GAipFoj8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vuyjS/Si";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6006606A31A
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 06:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6006606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuyjS/Si
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso2152460a91.2
        for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 22:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107407; x=1796712207; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
        b=vuyjS/SitZyDHeiZk0rTc3T2tFl2ebbrL7nsI4g+OWMZPVwYuoM6oXQOAowe9/Yw0M
         N3U/sN1KMRMoZfxAeC1WjF0ZSJhY98bRIGD+vlYCDf4A/QZBCVs5J9aXbf0b6JJRWnd8
         0QOy1LF9lhZGoNAO7vYl66/z0bfvjdrPKM5Tib7GqfHkMzeCOu8RhOELpXbJlkBW6kby
         2LgzLC/IEdPzicqPxLs29lbdtGhbmgzabe5bJ9s+X9Eq8G0/g0uVnKZcxyJq47lqJqOc
         6+wbUoBHlsDG3zNVonsS8vrHjDupN+HVHw2WYtCstWC/sVPsV7/7FvpgfMf/NxX9ubK7
         Vlzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107407; x=1796712207;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
        b=tSWgZpHA14tgNqNpxwJFhvmwcWHRWZFy7Jrc4yeI2P0k7ppYh1607CLy8b1W5V3T9A
         NU0jS6V+QVrs0MfQOaX8u1HaqvSsH/7AR7bY65SXdFPcc+mmp5PQvgo0qBoFLs3/P9Lb
         QHX5SysgEW8gGflf5Cso4JJzqzgnVj/rLl7OkW4yr1ED6V5mYjHbmIuJCarFoOwidzNz
         5Fnf2I5ZrMJ9xQ28MobM2GWCtHmGnu8U7cNMUBaLDs3vgL5r5tn4xCxWqcMIfWhFG3Li
         iOVO8mnyzxYco6FE/v+/5j9cls4ZCIcGozZL9g054P4/h4OPUQsGrHI7OeiKZwC8uL1R
         GI+w==
X-Forwarded-Encrypted: i=1; AL+hErGndwm1rMBWo8XkLCyVbHEfiVv2mqtu+E/5RsUDnWtpJz8h3fH2KRe1PARgvPxnDsY6X225I1c=@lists.linux.dev
X-Gm-Message-State: APuU4Z+MDD/FZg9Fk0io55ygpKfhYVeO7+SJlV0NIJmAekL2frt7FICV
	IWX8DHi82DQi/NOU8brvRMYxA2gGx+GYwiWo0B1BU4WQERYREfIXY266
X-Gm-Gg: AZFdTZcO9lunHmnHQzbioDuPIAGtEm/kcAFJfaRb8Nf5o158GE+n9IIPrIm11dp644L
	e2pe11CeHnSdLSjSRyDYYEcD+SLtBFQs713d6jUrd0LdItElxoguJyHRGDJpQKNL4hwPGuSYpxT
	L8YWljz2nkk/+IYvSKccMmuO2xjEjkM8dDgR5Gs7IWiKB2zIbtWQVT9vZbVg0SKhCBY5FoKmo52
	y460V/v/2YSrcGrTG9ZxOKZ2SfjfKpuPYJdMV+HjK9CuvjfaEP9p4FqK6W65msUn+d537HTPJH2
	+GRsZ3Bd8DW1sUtC9MWZOYFXRZx3PLaVa3KR/sdIaIN56cuoEpTAZS4yg9rPAdLN5epzi43Z+MH
	IQDHST0h4v1kreWUORxyjQqYO/6vQfsirKo6SytpE1jImo40qOAjsGN8WY/qauyKy+GmmBYAfCj
	pxJtZ4x1322rxU9RwD20EfzH91bkrMGZ57Po8Q5sV0DzeubFKzIzjoSG9nmRShiw2BtX+2kSKQd
	h5Xugiiqvo10I42CdQSO7r4wQCs3FRWQUIvriBVhAOefHoJGM8VHITiSQtGLPg5Vt4Pp59qnTnG
	f+AyguPBMKfnQVx7srgAR+qP7g==
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b55c8aa5f7mr6815990a91.63.1796107407283;
        Mon, 30 Nov 2026 22:43:27 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm55808728a91.0.2026.11.30.22.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:43:27 -0800 (PST)
Date: Tue, 1 Dec 2026 14:43:12 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: =?utf-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>, 
	hminas@synopsys.com, gregkh@linuxfoundation.org
Cc: inochiama@gmail.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sophgo@lists.linux.dev
Subject: Re: [PATCH] usb: dwc2: Skip HCD PHY setup when a role switch is used
Message-ID: <aw5r2RUIMrAfGTo9@inochi.infowork>
References: <20261130144132.619573-1-chenyou910331@gmail.com>
 <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>

On Tue, Dec 01, 2026 at 01:38:29PM +0800, 葉宸佑 wrote:
> On Mon, Nov 30, 2026 at 02:59:03PM +0000, sashiko-bot@kernel.org wrote:
> > - [High] usb: dwc2: missing Signed-off-by trailer in commit message
> >   above tearline
> 
> Right. I wrote the notes for Inochi into the commit message itself, so
> my Signed-off-by ended up below the "---" line and is dropped by git am.
> I will fix this in v2.
> 
> > - [High] usb: dwc2: skipping HCD PHY setup in dwc2_hcd_init() without
> >   DRD phy_set_mode()
> 
> This patch depends on Inochi's series [1]. Its patch 2/4 makes
> dwc2_drd_init() and dwc2_drd_role_sw_set() call phy_set_mode().
> Without that series, skipping the HCD PHY setup leaves the PHY mode
> unset, so this patch must not be applied on its own. I only mentioned
> the dependency below the "---" line. In v2, I will state it in the
> commit message itself.
> 
> Greg, please do not apply this version.
> 
> Inochi, would you like to carry this patch in v2 of your series? That
> would keep the dependency in one place. Otherwise, I will send v2 of
> this patch on top of your v2 once it is out.
> 
> [1] https://lore.kernel.org/all/20261110070627.217946-1-inochiama@gmail.com/

Please treat it as a separated fix. This is a dangerous thing that
I have dropped in my patch. This semantic change needs some check
from DWC2 expert. As you know, the DWC3 has similar change, but it
is not merged.

Regards,
Inochi
