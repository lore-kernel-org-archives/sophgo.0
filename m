Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305276;
	b=dA+D5wZwzVI2QvIdlNuecpiS6rnCcpw3HJb6dOn/XFS1e6gkp0JZyU5NHNA9PniJ4/BV
	 29XzH+yVfgPxHAumTedwsU0a2wYIE3E6Oiet9MnYR5lfIIBdT52BfxCX4/3DqQXURUIrR
	 pervkwuajMzyROHLVZkezk0DVKxSPgom8oqiBkuAoT6pmslh1tg487miKvF4ABGIX0s5n
	 AUncEg8dE2ZLyI3wdECyorSuihAye6XT76l+ECvGfVtITM2T5qOM+psdje9YSCYgihhqE
	 hbJ7dltpKG0MWjNdROagDAQItYh5xBfo1+edEcPTim6qofaYWY+5KncpjquiVXEkCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Ww/arpfZ27mVXeacLB2qR69V5X7hhw7l76wP7eEo5Ek=;
	b=JxGiCpDIBhX6BSTOvvALHkM9/gb27VSK7Pio6qGmI8ZR/DyVgQN39xI1O5mD4m1M+4LS
	 zXygLF2A9sYetU1jlNAVnri/Y6ztGEYhdwrNL8Kt/lGl2X2UMY8Ac023bE/iUU2ieR+09
	 TI5QHRFlrAwh/yaOKQQv5n8hSLVVQeLtysZuHh8K30ilMRIWrLcZCNZ2iYzJq1z3j2Ajf
	 9mRRuMFCZATFUNbmWj+ACGWXB8nKAxu5WmDzFz0F+9NGWUKZaFCsIqqrNpyeSEc4yzt5h
	 4+mc793X3xsPS3IlATwfnMfuAryfPOY85LJzcsxx4EL2qlds6F86o5Lg0L/hE9owUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnbTj+UV;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D448606A687
	for <sophgo@lists.linux.dev>; Thu,  3 Dec 2026 13:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D448606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnbTj+UV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0621eec70so105325075ad.2
        for <sophgo@lists.linux.dev>; Thu, 03 Dec 2026 05:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305274; x=1796910074; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ww/arpfZ27mVXeacLB2qR69V5X7hhw7l76wP7eEo5Ek=;
        b=GnbTj+UVeum7sIXPJkCWVJaObDq5/sm+wn5IlAO5Y+U942X9jfU65d5IRdoNWccPpH
         jJWZ99fUQHpASQnSH5s9tRygh6zd03MfpLwfIVeqQ2dyzbs5mwNY/cUbkZbLfneobu7z
         pIQQuZnG3Yrqf7fa3ulWU9OhOrq0TZV3Pr7iTcBhHdZfGIVpXwZPUDjfdMOORpooes3c
         d9bX92aGRE3IDVg4CwMjSDXQbI4lAQyco+ZyhVMmu4ObVd+/fUCrfKtgAYBpZ+4BGAKX
         VwgYl+cvotvWR23WitY08gdn8kBBwW5tyrl+vUKOkjUTsMumcx3BEId4DZt+xA5DxU2d
         7snw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305274; x=1796910074;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ww/arpfZ27mVXeacLB2qR69V5X7hhw7l76wP7eEo5Ek=;
        b=ej5GRl1Sr9lQ3jvNWQBWy8hSkUgNbFxG4u/swr9ntDlyDd/5OkFuwn4u+2SJsQkKCk
         GUKWLMA6VoB/sZb5Ct7HCHq9DDbgRw/R+xBZKNTcCGQc0vts63ydN40H5TEsH5kOilrm
         UWTmCXweiekGzV0LKkvFSCiZXpCSXUamBT7/J8qzYau3U3k8nv7Dzk/zUFxI/KWCqiNu
         2jfWV55slIEdaQF5LHytcLRt5svGcFgsKbBrJ/Y2HvJ+8dPZXE2+V/c7jXcoG+lWeS2x
         Yf53tFAmzHMUb37PqE6sLuuoRBEUPEdKDTQuy8k9GI2bci83obib0k8SEY2mxXK7fxSi
         /XqA==
X-Forwarded-Encrypted: i=1; AL+hErFchZwNiXtai5AaRO28HrIy4sMPvEY/cCgaIaBwsysdUdb34rsKn5HUaYDBOhXCfjj/gh+g10U=@lists.linux.dev
X-Gm-Message-State: APuU4Z9kKlU+whgmrFpqrtjf1aZQGZNQFHNhpbTzJKSJgo+da0rkvkpO
	O3JFlcdooGKvRxSErUgx1nKU3chKwjVdPg5nqIOV1l9/qlvMvTfzb5KS
X-Gm-Gg: AZFdTZc1ZWFeyaiUiovihnX/V3f6AGDE5rjplhT4bWx0CeexH0yyv7l8RmGfC4wdStx
	NroR1Kj1RdhbxHmg21k4MjgCRr/BGhD6dngxq117l01X0bDA+QZLHD+rBcbw/2ydolSThxpXVjD
	uU2tZ6vsmtYX9sm2qde6ZdNJzW7lWVUz6prsmQRSYKEc3ccf9I7EF73lAORvH38j3wAkkYhnxXu
	BdNhbag869QyilnbjSdl1GPF/V34Q8avC6iDLwgkwr4sARtSAiL0XmfLMBgeRmp7gipJt7WlTmt
	C1ILefhlDjm7EK8Q1mxttTU1uvApFiwCT1TiWabN7tXV/tEVzqlFJk7xcl1SUI94J7k1ksBo3i5
	dtgWMhLpSVVpMfNlBR7H2GHtAK8wHCsthBiCu2DCZePLYOIOiiUqrVypA6Q5mHzTAxC/wGFdDBX
	MP4s3VBflGiG2O/sXYC0PCVO3LB5Byxku/0q7YRuUdieQSE5GGttolfh/26vwOTYbbnqehJ8Ufn
	5tBS9SbszQNIzLpOZyq1d5xLy/ItL3j0dUo1S3ZZRttxtHjX3EutX2jcEy8dJEnPdYTVqL58yrX
	Jda7mEzr5xsURbFJ4ece3/k/YAo=
X-Received: by 2002:a17:903:a8b:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f042b6ef73mr461364445ad.27.1796305274400;
        Thu, 03 Dec 2026 05:41:14 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f070a12491sm196613345ad.8.2026.12.03.05.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:41:14 -0800 (PST)
Date: Thu, 3 Dec 2026 21:41:07 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Jerome Brunet <jbrunet@baylibre.com>, Icenowy Zheng <uwu@icenowy.me>
Cc: Rob Herring <robh@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, 
	Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] clk: sophgo: sg2042: Keep gates used by firmware
 enabled
Message-ID: <axFuDVOBT1fQRtDv@inochi.infowork>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
 <179624000421.3767986.8173736547788472972.b4-reply@b4>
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
In-Reply-To: <179624000421.3767986.8173736547788472972.b4-reply@b4>

On Wed, Dec 02, 2026 at 08:33:24PM +0100, Jerome Brunet wrote:
> On 2026-12-03 00:29 +0800, Icenowy Zheng wrote:
> > 在 2026-12-02三的 08:50 -0600，Rob Herring写道：
> > > On Fri, Nov 27, 2026 at 04:01:32PM +0100, Jerome Brunet wrote:
> > > > > On Milk-V Pioneer, firmware uses I2C0 for the EFI RTC and the serial
> > > > > flash for its own image and EFI variables. Both sit behind clock gates
> > > > > shared with devices Linux drives, so runtime PM on the Linux side can
> > > > > turn them off under the firmware, and GetTime() returns EFI_NOT_READY.
> > > > > 
> > > > > Let firmware list such gates in protected-clocks on the clkgen node,
> > > > > and keep them enabled.
> > > > > 
> > > > > qcom, the only current user of protected-clocks, does not register such
> > > > > clocks at all. That would break the I2C controllers Linux uses, as the
> > > > > DesignWare driver needs the clock rate, so here they stay registered and
> > > > > are only kept on. I'm not sure this fits the intended use; suggestions
> > > > > welcome.
> > > > > 
> > > > > Tested on Milk-V Pioneer.
> > > > > 
> > > > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > > > ---
> > > > > Changes in v2:
> > > > > - Drop the EFI MMIO patch, Ard is taking it through the EFI tree
> > > > > - Use protected-clocks instead of scanning reserved nodes under /soc
> > > > >   (Krzysztof)
> > > > 
> > > > Hey Krzysztof,
> > > > 
> > > > Using protected-clocks in the way proposed in this series would give it a different
> > > > behavior/meaning compared to what introduced it in Qcom:
> > > > 
> > > > - Qualcomm skips registering listed clocks. A consumer requesting a listed ID gets NULL.
> > > > - SG2042 still registers listed gates and marks them CLK_IS_CRITICAL.
> > > >   A consumer gets a valid clock handle, can read its rate, but releasing its enable
> > > >   reference won’t turn off the hardware gate.
> > > > 
> > > > Having different meaning for the same property is not ideal, is it ?
> > > > Eventually that might be something we could fold into the framework, but that can only
> > > > happen if the meaning is consistent.
> > 
> > Well in fact the purpose isn't the same on QCOM and SG2042 here:
> > 
> > - On Qualcomm platforms, all resources specified as "protected" in DT is
> > really protected by the TEE. If Linux even dare to touch these resources,
> > the TEE will consider this as tamper of TEE security and hang the system,
> > so these resources should never be touched by Linux.
> > - On SG2042, there's no security enforcement on these resources, and Linux
> > has the permission to access them. However this will render some part of
> > the EFI runtime service unavailable, so for the sake of EFI runtime service
> > availability these resources need to be kept on by Linux.
> > 
> > These two behaviors are not possible to be unified, although the latter
> > isn't restricted to SG2042 and is common on EFI-booted embedded systems.
> > 
> > Maybe a new name (instead of protected-*) could be chosen for the latter
> > behavior. Considering it would behaves like the `assigned-clock*` family
> > when in the clock framework, maybe something like `assigned-clock-on = <0>
> > /* doing nothing */, <1> /* keep the corresponding assigned-clocks entry on
> > */;` ?
> 
> 
> For sure, It'd prefer if a property had single meaning regardless of the SoC so
> not protected-clocks please.
> 
> I thought this reminded me of something and we have been down that road before:
> https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git/tree/drivers/clk/clk.c?h=clk-next#n5600
> 
> So apparently there was good reason not to do this 10y ago but I don't have
> the history on it. I'll try to dig.
> 
> -- 
> Jerome
> 

Hi Jerome,

A new name could be a better option. My understanding is that the
protected-clocks is more like requirement from the firmware, so the
kernel must ignore it, whether it will hang the system or not.

The usage on SG2042 is more like a negotiation between the firmware
and kernel. The clock can be referenced by the kernel, but it is 
still controlled by the firmware. Maybe we also need a new clock
flag to mark it. Mark it critial does not tell the kernel that it
is controlled by others like firmware.

Regards,
Inochi
