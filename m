Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322873;
	b=mMtO3+tcOQH2qu4INFdDoj5QQEmiQx1mjTVqpQZlGWnwELcivUrmfXu0suJG/Grw/4FK
	 1c9x8/mxQQHovv85FTZWRjTbMbuFJ+cHGkwpxnR4jcJHv939OmsssOuXPQ4uFVTTjzYpm
	 tEFZ3l3eq4D5t4OrQyL2egrKKqJaprP+XfOU+HX/i6sNCoLFc4Q1WNaUA9CGSqscBOFIK
	 zo3wfrVIqY8sQIbee3H4Pq2xcs8D54y7K7X53IKrMWTVcta/pSjhLnMdB2p/uFvTQS4mQ
	 nsPVT/EVKEqzVcvV1ije3XDJCvQvU6cAXh1HmGkgARl0oNOvcKLDW28Zp6g4M5zGqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
	b=MqsxlpSxrNZQw+00OH9c2g0mrXKV+0KOESxx5VUYIekisx38GvMn3lKQLsCCCo41s0G5
	 xTO015yuELssQOjIwyKDteS6e2G+5UhGVgsylxmyxFWv2HzUE3n8RS1RT5hHvTILbSugs
	 cNhEIhYcaA/TecxlI4rrgc9msGn9WQiPGLS4Sosm8K42R6vipQ9lgEAvoteZjSnDfLeqw
	 VAPxOyTHBeUdwrCxfjnbldUV2Es3NbTU2mbTG8aGBXcVLM5xOKC+0R6/vzmprjYlq5ZaU
	 Z0UsVqZMmDw6mSHP5JXAYvJpWo84m+3wq/WZTIDRN55g8sLu7K19xFHatQM3vb+NRPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RVh31zHC;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E7E606A32F
	for <sophgo@lists.linux.dev>; Thu,  3 Dec 2026 18:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E7E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RVh31zHC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso530165e9.0
        for <sophgo@lists.linux.dev>; Thu, 03 Dec 2026 10:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322871; x=1796927671; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=RVh31zHCBqb0XRtwGdDA1qzyAvbjUGDkIQFpxYd6DqPyxdr+xYrU7fWQIYfkK5D/kJ
         RaItryH7L1yrwPZg6RFK9AKmB7qcKW5lOhwsbEPZ1YCUROnMKn/MPo5sAp9ePv8lyT5U
         RrjORrL7opbGTUqqdCHiEOSyhNjoe0H8JfDlN7Zf+IapyINRix+Au/EF5TlsPbMNrZ43
         BiLkYGOaxAMGvtCXz4IUuBE96239aZ9L/Nto8HUPi1fn6Dtl3PFEJ64/d777vwq/ADMR
         dgPpYqHXhzGPLdfkpX67rmFQaUXWf0I+1Q6klUQS/9PLI9VnUvTCFGzVHnmgrfrsJEOk
         otDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322871; x=1796927671;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=HLGSzBTIG4CNb7k9ZbuuR9XllY+JrSYXbsbOIvk8GqfahmTHL4+lJ79FISEoXdpz3X
         CS2sH84F/dPpxi7xPnVIVHhaxa1bNBc22SDXZuQpQvQ/spGtDlgtQ7Ygt6ExrtM4LeiJ
         QLZTnTCCJ6JNO23Oe+KEQVqQAV41SKN40hWdhdiUFVR7POLwyBpsHk1y5OnaABiFQ8NG
         weZNbJEbLXAqkhh/DtU6tBx3Xoxx0ZXbi/QXkgaXH78PYraAP9QkgALPPhrZLWyzDTR9
         rGA8io10ili02I+4AS2gqzDxxDVdzCZaxJQf/minByW+XRPPC2Kks2XnkDUWwQAd2+0p
         zfcg==
X-Forwarded-Encrypted: i=1; AL+hErHILWm7bssvcZWcbiYnh4PJivKSaljDhpudYHlFtM+KqlilZqvkAFu3Rc3FZa+O2zZqi75/mHs=@lists.linux.dev
X-Gm-Message-State: APuU4Z926C1D/7IwdTYpHHzKLMBBIoQYWRpnzDuaBZCxw3FrukGoJHqU
	NUsOPpk6xgrlq+YgoidzYtAdyhMz0cvfaQYDOFilM5kknx34uE9goubZrZRZzizzYos=
X-Gm-Gg: AZFdTZfKEy4EGkd2ip5CfN+F6WR3ujRH9fSuQxuX8xUVn5Tb32foyGOgCyASmLRNNKI
	S/7kWuf9blcZYyEKgOE2aoKLUI1WtO7u+HtXLkJBp3sM0M/cTo0MBDQ2VSq+XYvb265MbrpSunK
	0Hskr4ROkP7tqHtRXrNCOeYfDjMyucYZFmVS326GJ9K6sZwaYX8rrrdYobw9bkK4hC9SuB+bNOU
	o0PPoXLJNqxRO5tphwpko0r/Kt/gkDaqR2LSY6Bqv2FzMd11csQ9OT1BaWQpsDojocO4IdwacJy
	Qf2/vaiDhYrW/IigZpeifDrjMhQijoKkEKy20Bjz2TJ5fAxvXOCK6ET/hi4O2um85hKpRwXfORI
	+8Fb6JJ1BJTojO9o9SI3gh985xjF94UdiO9vGTrp3K4R37f0oPVpr/0RigId6kkBNvh0jdZfqWs
	9ZM44+0N6l24EwLaBSepyIcwA+fBumARbrYC/8OJAHRINy08TZM60cj5g/W6SaljVWEwCLfaPBo
	i7dpeyPs0IuXSBhGE6xLTyglSEB7KmGtoD1P50KlQTH99FhSAs2q+dCvNfT4KO75w1DVoJsHDwg
	zJm4QzuRZoDolMS0SK07ZnE7o9C0PR6fj4ZnsLyY2ImwAGgA
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr103454145e9.22.1796322871383;
        Thu, 03 Dec 2026 10:34:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm676999f8f.26.2026.12.03.10.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:34:30 -0800 (PST)
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 0/2] clk: sophgo: sg2042: Keep gates used by
 firmware enabled
From: Jerome Brunet <jbrunet@baylibre.com>
To: Yao Zi <me@ziyao.cc>
Cc: Icenowy Zheng <uwu@icenowy.me>, Rob Herring <robh@kernel.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axGvtPcYNBXVHOtK@pie>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
 <axGvtPcYNBXVHOtK@pie>
Date: Thu, 03 Dec 2026 19:34:29 +0100
Message-Id: <179632286978.3916230.15353016991874586858.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3947; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4PqDGtDyz51Q52Em1hmSQGOoHnT77iE21pD/L00Pbbo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC20zz4iaz/+tcaOvSFR3fedtKe2tpk1Vs9Izkqdz7f
 j8SND/RUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIk8mcrwP7jg/dWbCZeiHbV/
 u/ct31bX/OYop2T22Z9vmPx8cwy+MzEyXBfUt4zczXaQJXaBtvzOR0VHKj1/Z9dOdHP/v4qnP+0
 yMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 18:06 +0000, Yao Zi wrote:
> On Thu, Dec 03, 2026 at 12:29:33AM +0800, Icenowy Zheng wrote:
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
> If we are introducing a property to protect clocks used by firmware,
> it should probably protect all its states from changing, e.g., rate.
> 
> The firmware might expect a specific rate for the clock, and if its rate
> is changed by requests to sibling clocks sharing the same parent, the
> firmware wouldn't be able to restore the expected state without racing
> with the kernel.
> 
> assigned-clock-rates/parents aren't a solution here, since they're only
> initial settings and not exclusive.

Maybe something on the same model as gpio-hog ? the use-case looks very similar.

-- 
Jerome

