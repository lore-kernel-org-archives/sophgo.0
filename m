Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796103523;
	b=4XwBE2hXpkTjDUQzRnCzvQE4RePuYuQrvpEcCJ61j2jMOP9QIqhz3wwrsGF76LKjDyK1
	 dau11u3w2hGYMR1NozDhfbgOzszt6evkXbO7ySEeOqSDOyFHHvteaKFdWGIwnLSlvjOIE
	 AAv+YOVzKgetEvHpxtRz1IVXAPU0QiC44l9xceTPhobSEVCRuxUJ61EacrF1B8Tt/lE6H
	 ojwKilbudpm0uLtp5Rl5e5iYFi3hNdtpxvwZz4T9TlYH1JqWcoUNb0EBitIkU7aLexw8e
	 JJQQxFol7A26sCbHaVfOwfnpLFd6Qb/wB8xLl6EhPB7MMvspdOHRSuhEWzOrjUvHSuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
	b=ynztzOryKgklaOIwQELEFdB2ajIVHXsvRAks3Nqs15EGXlUBwvwyrT1VnkrEuaP1HC/G
	 F5v9G4dyFOVKdczPQXsih4MZSefTDKYULlg2Hsvmf08XVk1kADr1FRXNTOll7bG4ixl0N
	 w8jsTrAjGiYjrU2SsbEyKBbSGBksOGM5QNxBYIeCbnlw97Crri6daTfI9qBFCK6oYP39R
	 Q1kirm/l1EaFypZMaukC42Sv4WQvccs27aklOPp8sFNsaB5/MZnmle0k1feaWu4JWwUqi
	 HDu/X0Kzbe4YgP0LC1eeir8qNJ2Vd2ILKOiCgjt/cIVL7oHH7mHndc/mdKStZF++sAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzKHKAkZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6449C606A327
	for <sophgo@lists.linux.dev>; Tue,  1 Dec 2026 05:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6449C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzKHKAkZ
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so971841e87.1
        for <sophgo@lists.linux.dev>; Mon, 30 Nov 2026 21:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796103521; cv=none;
        d=google.com; s=arc-20260327;
        b=Cm7thVcNgrf4TMB/ZlwmcrWyoWvDMbw/Uh2Kavdr3thyPtK6kxHEikQNoK+xdLSNN2
         lpQq/vMv7hQ+ChM5m8LCVr5ShcDiONV3zFzn7FhAbKs4EZtCkO2I5tsSa9aIs+VIWid0
         xA9eN4ul+UDE9gKoMANjGL18LkoSV5V2bvECUoArroAdGrVff02O3dAyuMEBBdEmO8eM
         hOFKxLYCg89D+Kez360Uf03coTfqHO1ordF/LXCGDMF0HGuTjyXagoRHPv/jSTgYKGAM
         p9600ecHeax8FZ00X92LXqstrDJg93HDN+s2GX7xQeRdPkWH+e4w56uqJ+h3DYNvFORY
         LiYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        fh=KjiXo28JxfKl4fEXDtsuAPfDLYLLak7atbOAp5UCIM8=;
        b=MIRQHjxkHmSFqPO+sfAlfXfnMY3V16RVMCk012wjnTnhFs2Q/yjqtOsUY6k2pAFXgp
         +nJvuOen+FXWbWnd1OkDJsDrOzkMk7GmN1l8IK3PtFXNrufYg9rs8+t40NcI4m59Sq8j
         tZF9mv1PUSQ+le8txtpguCzsOP3779qT0hGpzl232i5UEVcEzILRf1p963FwKw6aVklO
         BOkMRi+MjvHpaYdf36wqyvQN0KHJs2NdJ+nkGYSBLrYkhvr1Q+6kZr8DAb6NxqXaStRD
         5+LkOXhfDZrgiUWkVyZH/Rzilsa1yktd9upZzglMpv+OKAvL1zFSmS0GEOHLbWy+AtTN
         /2Bw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103521; x=1796708321; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        b=wzKHKAkZWS4m2L1+cQEk/SBTzOV2Rn4lb0FjQMPanDZGHKAFrEHRIfQbBc/ZcY4Qs0
         dn6T6V0UPKFRpWQh4IUdmj25f8CqZOnczombnQfllSHJryvJC0zfzRyNCD+wRHCo7Tm1
         K2ZIDhv1PuuJ+a6Dnz1KH/bMGKoyU9bOKDKIhfcehPGJB6UlpNna//RUKbemwzSNIv86
         ZMyLcqwpDNXfI/W/NwOcTcr6pUVj1g/5Y08wHgJnsfj/96k/5DGI+vg64dAysJrlD2Hd
         QPrPQauwewCKpds9vfNjW3i0FtviFM77QWrMlgVEClevpHamF+MJZKThTTj/l6oCHggr
         HHxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103521; x=1796708321;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        b=PyYD/DVYqzRyAyH5Cx5hyTnM/lAUwZIQt+xWsf9wpsuSDnYWeTg6TMrl/rHFhvmqDF
         beV8dpBKwDhRXZZzixOH3V3FsV/Yiwe2WjC/DmF743DVCJ4pFRgqmRW096e4ZBjRoQVs
         QhxPFCPHyIEsNOtW7YBL1rQBLNmSxPi1bkReZwFbSuqzTJ7mRPDRkKX36b7HuUPUXVMc
         UD4S7EMsLNSoUic/bVsVQoc3gsPn/aVOckErFWlBO3tb7tVc9XW7ZSc5o/X6NUrGV8Jv
         NnbhcvfmVxtdEQ1cPSzd39Xo7it5+dBL5pgMIvq4NOCIpW8UWn53sllXfLnMv/gm6651
         aqPg==
X-Forwarded-Encrypted: i=1; AL+hErH6anLCPPHav6g6SZsQguvCKcB6ELQ3gATfFdoiLeH62K5HgtbcG+1dFqvU/b1Rc7U5CRFSwfs=@lists.linux.dev
X-Gm-Message-State: APuU4Z/AqPAlZ6rMG7u6TKS9dekADmHcCp1P35pL2Ru0YODrE1hw0GVa
	mwf3mgGWyUBQYHFUM0/Iu2KYqAak7ZxpEaID8evICN7aCQCYMRviy43v/bU18yfJ7jT+PjoaCeT
	PzfF4NqwHqwKJ3vx9QAyZLmgDLyYUfOA=
X-Gm-Gg: AZFdTZepHXmn0HO/9mbPUS7yjLAnsjWf/KNKmaFcDv1RZVeZd7aXlCz/v0cnH8FFb7a
	8mEO5CJcLkG9MiOT1jLiQ8XNPAJfyDC8ru3AkiTv2a+lwCOqj6yT/UTDd+dwh0ZYqDpkqJc4Xo2
	he4wMTJvKl6EiqScMnCpwy7R/F6QqXtKDJm0F/6veSPc409JUIpaZUEV0xw8eUJyfDej3MrnElg
	xqK3N8uO1Dz+wA4SiiEtr4BmiqF/kmWV3MVK/5dwJ4u/wRhrT9HcjoOaafa5z7I7n4LoT6s+LaT
	0JMDoIC+BoEwzo1ladhi1dJQ8sS2iE++scK+qTBz6b8szhRWiYpnzw1tu7DeGS3Hh5gfGp8eZme
	KWMwJzlgu1f2bYQVZ1ctI2MiAsedsk2HHSP5NZv1W2Wni8yxT6+7B36NwLJ8UKgDefErM2sNS0Q
	H60jy1cSy0V8Is+JqkktJRusmAyGrtiDNMvKFdHf62
X-Received: by 2002:a05:6512:31d5:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c1bc6b22b3mr13109791e87.2.1796103521322; Mon, 30 Nov 2026
 21:38:41 -0800 (PST)
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130144132.619573-1-chenyou910331@gmail.com>
In-Reply-To: <20261130144132.619573-1-chenyou910331@gmail.com>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Tue, 1 Dec 2026 13:38:29 +0800
X-Gm-Features: Aa3M54pC9KtWLDm1EDbtRSHU0cKZNRoZiqoAtOgiT4OHgBML3CxB_jNkuYee1c4
Message-ID: <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>
Subject: Re: [PATCH] usb: dwc2: Skip HCD PHY setup when a role switch is used
To: hminas@synopsys.com, gregkh@linuxfoundation.org
Cc: inochiama@gmail.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sophgo@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 02:59:03PM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc2: missing Signed-off-by trailer in commit message
>   above tearline

Right. I wrote the notes for Inochi into the commit message itself, so
my Signed-off-by ended up below the "---" line and is dropped by git am.
I will fix this in v2.

> - [High] usb: dwc2: skipping HCD PHY setup in dwc2_hcd_init() without
>   DRD phy_set_mode()

This patch depends on Inochi's series [1]. Its patch 2/4 makes
dwc2_drd_init() and dwc2_drd_role_sw_set() call phy_set_mode().
Without that series, skipping the HCD PHY setup leaves the PHY mode
unset, so this patch must not be applied on its own. I only mentioned
the dependency below the "---" line. In v2, I will state it in the
commit message itself.

Greg, please do not apply this version.

Inochi, would you like to carry this patch in v2 of your series? That
would keep the dependency in one place. Otherwise, I will send v2 of
this patch on top of your v2 once it is out.

[1] https://lore.kernel.org/all/20261110070627.217946-1-inochiama@gmail.com/

Regards,
Chen-Yu
