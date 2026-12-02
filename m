Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240009;
	b=i6n2xhF/0LnNEnYKlVU/pZYp9PMmX3guRPpTWrgvCXJH7a6TrkUS4LuJ4eQ8C5k4kc6K
	 P3CLdqrTAbozPHnsg5ld1LWpZFzcOmXIRUuRZAysXFBijnFyLQBRYzshGuHu/B6G/IJSj
	 U58Vj+jEZlcZJMBq3MUTAFiVD2juE7Bsah5tgMXWsj8Nlp4EiUQLQ7+VAXnSxrWhvYQmS
	 M826FYiWlvuzvu0Ivbq2/zwrKiysFVZ6UFd8YPYKJwFF3A6eDaDpMzthRnmVQPU8ez5Ip
	 y9Kou4zxxVrMOnu2kBv5LUkncuotsrVjuJM/jJUsZbKPI7CywXlxpFsfYNBbKGMjKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1c17NNB9an2nqqe/XZhcM9yTjxjh2SwV5bjNwxST7Yk=;
	b=vXlxyCN6dUYgkaikjQiuefzlPSFCYWRiIDNnHco37iifLU9/5yajn9RsakCdrLTCnp//
	 RTPEms2wVKODbNycNh61aEnNSR5cYpXwSt8d/Sprin6Az9MWxXmG/BqfXut22Szj+cXAw
	 HDiBcTryCR1BEtXlKONfQa8kRXsvtFUIHWW8/HI/+R8KURyT8MkpThy2Vw0+cejhXD8e5
	 jZ21/s143CalKBioJ2XHKNljSjOAI0sraABFQYfyltB+PToocZpiaOG040L6rOek1O/cR
	 /9fhofZgTXw32pjl0B3uLNynzEU2l2eHhhDhJKOCuc5q/m8adro+z5quJKzwC4J0afA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jO7T4S4Z;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E43606A32D
	for <sophgo@lists.linux.dev>; Wed,  2 Dec 2026 19:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E43606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jO7T4S4Z
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so14944312a12.2
        for <sophgo@lists.linux.dev>; Wed, 02 Dec 2026 11:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796240007; x=1796844807; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1c17NNB9an2nqqe/XZhcM9yTjxjh2SwV5bjNwxST7Yk=;
        b=jO7T4S4ZxOkYGcQT4qeUJqJLkWuG3k4yMt8jX9rHR7GIhQ/AXTue40e1UtsqP155vH
         g1A6nZMXNM0tj470Qnvn0gmrWnO5PrWYFyLgOOye8F2jF5cSJLimH8nA3OjfW/WeMG26
         Q2PMy1IuMQfUch8jXRZLRzISa7D1lLz691eczrslm0gKasavQYwB4tZ9Al1zGmq32bUk
         9fJ3mc5wQCH/4s5m3icsmeH1Rid1toY14eehyz7/Z2+ZEBo7g1LhtL6fphbqI1y2U1aO
         tQkoDPpYdrWFfPmQ4thp+Zz9v/Kk1c6MdvOln03JaBA14HeVjA5+lRNfvLOGkS3ejQWk
         erow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240007; x=1796844807;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1c17NNB9an2nqqe/XZhcM9yTjxjh2SwV5bjNwxST7Yk=;
        b=ObyVgKTRztRnb99sH9nW5s2r0IvSgqDHBT8GauUc/3WWRxx2MQiT1ISU4GoTpat7f2
         +feU2bi5zJjx9SB4y6fHXqgt7+wMCcQ6PsflelHQo4kWnHpUs/W7Vux4JqSqkqKE/1b1
         RyGPgeFKbZK7uk7wIljrTaSbkpMpi8kulSUDYubiQx1DXlu1kQVWpG3IBphZVuqcn9SI
         GqIe/TPoEORBcmqjeNcQciTUID62j4gatWZWR6bFl/L3StX0aa8h3n+4GDDSVuJ8UI52
         lu9zsUwJSOkl3fnbj3/e/14lq8TDZM61i51FF7FBxDR/wmm6q68QzrBCweRcZ/O/c3Tr
         o9KA==
X-Forwarded-Encrypted: i=1; AL+hErHpBbRZz9vHEZG7KXYeY9fbmqQuwwqPiHHvKYU0E2gkPErksXpVlf6Yl4H/qNGvvH7FyGS/uuw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8FuIz9HSg+Zi9m2deXCS5DA0xMpOLivGg83d7lQad0+WUF5n9h
	olW0zjRxoxCFFs6wWR2P9hvbhBV6D3eBdMJKVxd3v472iAMoFzmvY2NM0K6x0TUUcgQ=
X-Gm-Gg: AZFdTZf3xjqPF6bMDkbe8mNKNqw6oynzC18o2Cq7fsMbfWkz1jHWADrOmNQ23nZvH+L
	bpWTnzYUirk9Vz2oUXTX8Hc738SR4JRotH/Ojl7S+xg4KHRAkkksypxadpdP0ozTaQY/uMEf8R/
	XbGPpYDHVsevON4s3Aa2CSnSJmmRC55Tu7SEmIbi/YXPulo3yw8UmNVTj2O1PLEuzXY2VtR8XhL
	oE09lElGUqcJUPN1eJBdSZoFbq94a28kIH+YYrBAT6IKas3mR8SaUo1F+NO9cgk7Qmj5y7mVcQq
	xYDveFrkLD3jyyLiCg11jW4cHCfZnfb9RqxX+atSs0TWAHwY+UIXGn+4oGNmiWI+97MaDNjtL1k
	OVpQ2gT8IUYKdpetZD8HQY9mrPgKTbWhR5EPWzA1aemcQCCFvC/a3C5kOwVOgckpM+Ll0IgS0al
	T1CpMnh26hI5u8QnCQKBGK7XCDWe7KWMhFXQst32jIe3zP4GJwsjkxlq1oAwE+dYd5ea4ABlaqc
	Gm0haCcvDNLFKIx4HpuEN7oyZyEEd7FyV1BxMsAFs9I5B+axkfYYyLi3pWOgSOvHnRm1839MYfY
	PpHpA0DZp3oryZ4b7haPWmLeTsAPVYKtBuqB+jZwCSALmgey
X-Received: by 2002:aa7:db4d:0:b0:6b9:2910:423a with SMTP id 4fb4d7f45d1cf-6ba37c7bbfcmr22321851a12.2.1796240007240;
        Wed, 02 Dec 2026 11:33:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm17322258a12.22.2026.12.02.11.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:33:26 -0800 (PST)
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
To: Icenowy Zheng <uwu@icenowy.me>
Cc: Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
 Han Gao <gaohan@iscas.ac.cn>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Yao Zi <me@ziyao.cc>, 
 Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
Date: Wed, 02 Dec 2026 20:33:24 +0100
Message-Id: <179624000421.3767986.8173736547788472972.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3592; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=CJzoZicZTSaWgD0YhUFtPGelbl9CVtU8IbuYqn/rEBs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkCRS2hrzYd3Sn19vAib/H8jGVSATe3PPn27KlQ8KFnO
 SblGS0tHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIikKG/8EyzQkW/YtOZPiv
 VLp52jWq9qU0Z6n2Vq4VRTYunP94fjP8Zp9hYxTQLpmc+DwzxCxdv+K0eidvx5djRQxWTe3HnyS
 yAwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 00:29 +0800, Icenowy Zheng wrote:
> 在 2026-12-02三的 08:50 -0600，Rob Herring写道：
> > On Fri, Nov 27, 2026 at 04:01:32PM +0100, Jerome Brunet wrote:
> > > > On Milk-V Pioneer, firmware uses I2C0 for the EFI RTC and the serial
> > > > flash for its own image and EFI variables. Both sit behind clock gates
> > > > shared with devices Linux drives, so runtime PM on the Linux side can
> > > > turn them off under the firmware, and GetTime() returns EFI_NOT_READY.
> > > > 
> > > > Let firmware list such gates in protected-clocks on the clkgen node,
> > > > and keep them enabled.
> > > > 
> > > > qcom, the only current user of protected-clocks, does not register such
> > > > clocks at all. That would break the I2C controllers Linux uses, as the
> > > > DesignWare driver needs the clock rate, so here they stay registered and
> > > > are only kept on. I'm not sure this fits the intended use; suggestions
> > > > welcome.
> > > > 
> > > > Tested on Milk-V Pioneer.
> > > > 
> > > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > > ---
> > > > Changes in v2:
> > > > - Drop the EFI MMIO patch, Ard is taking it through the EFI tree
> > > > - Use protected-clocks instead of scanning reserved nodes under /soc
> > > >   (Krzysztof)
> > > 
> > > Hey Krzysztof,
> > > 
> > > Using protected-clocks in the way proposed in this series would give it a different
> > > behavior/meaning compared to what introduced it in Qcom:
> > > 
> > > - Qualcomm skips registering listed clocks. A consumer requesting a listed ID gets NULL.
> > > - SG2042 still registers listed gates and marks them CLK_IS_CRITICAL.
> > >   A consumer gets a valid clock handle, can read its rate, but releasing its enable
> > >   reference won’t turn off the hardware gate.
> > > 
> > > Having different meaning for the same property is not ideal, is it ?
> > > Eventually that might be something we could fold into the framework, but that can only
> > > happen if the meaning is consistent.
> 
> Well in fact the purpose isn't the same on QCOM and SG2042 here:
> 
> - On Qualcomm platforms, all resources specified as "protected" in DT is
> really protected by the TEE. If Linux even dare to touch these resources,
> the TEE will consider this as tamper of TEE security and hang the system,
> so these resources should never be touched by Linux.
> - On SG2042, there's no security enforcement on these resources, and Linux
> has the permission to access them. However this will render some part of
> the EFI runtime service unavailable, so for the sake of EFI runtime service
> availability these resources need to be kept on by Linux.
> 
> These two behaviors are not possible to be unified, although the latter
> isn't restricted to SG2042 and is common on EFI-booted embedded systems.
> 
> Maybe a new name (instead of protected-*) could be chosen for the latter
> behavior. Considering it would behaves like the `assigned-clock*` family
> when in the clock framework, maybe something like `assigned-clock-on = <0>
> /* doing nothing */, <1> /* keep the corresponding assigned-clocks entry on
> */;` ?


For sure, It'd prefer if a property had single meaning regardless of the SoC so
not protected-clocks please.

I thought this reminded me of something and we have been down that road before:
https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git/tree/drivers/clk/clk.c?h=clk-next#n5600

So apparently there was good reason not to do this 10y ago but I don't have
the history on it. I'll try to dig.

-- 
Jerome

