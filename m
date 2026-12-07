Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605973;
	b=ZgsHBgFVEUrW6C5U56sUMdAYT8nzOVsay9LCb9l0btWiBfzOpyzerTE8XfaayA6+7GCF
	 wbdxyIWlVY1O2NtAIZr3OH++biuSiDEo0PX4p0W85MBveMQoXa/oNYvhA32mQi5aZPD2w
	 LkgGy82HH1Y9Mg7r1USY4fkGuFmWE7zfcqQ2OEMcMJtB3BqnuyWl8eQ1USTCRLIsFjfmO
	 qEomViApdOKtILmBzmWV4JHkYx9hiJaoC2Tnv7EoXXevvnoKUdopK8ZRoM0ooRTsM48LH
	 VkI2oVi8C3lbYK4nL6lSxwJADy8oqunTMIloxWwKGdmgZK3Kt8mz59x1FHuE/u8jcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
	b=BolfeosXDMsEGKuDkiRhfV2mCpGUHqT1eTwM3tV7jGd8NpBBRsAYzHhicfvixsGqPTK9
	 jDWAQznWxPyKxjaWvfVexObuliUcrGylnrG9Iuhj4gdkHLVSM076ay2ipmBZHynd2EeZ/
	 eZAyKTixi3vpfkeTis3vzfUXibCmnydAizIB8YyISdwcY4zraZV+mUy11WmlC1az6wrzL
	 YT0YN0SY+5HaAuw4waC3+YGzKUPbrw4oTV3uFbTkGeb1aty7VnLm2OE1kvD12jir2Pvf8
	 zxt6NbF7fWU3LRvFCTnDIc7knXOS6MUa4Qv2B0lF4HEqARFNPLvBaFdB8UksnZm+Vbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPduMFfg;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED012606A332
	for <sophgo@lists.linux.dev>; Mon,  7 Dec 2026 01:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED012606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPduMFfg
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dff56e9033so514829b3a.0
        for <sophgo@lists.linux.dev>; Sun, 06 Dec 2026 17:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605972; x=1797210772; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=uPduMFfgfl71tIZiHsHmDCkXNyYY0DOpIkAozBlNwziLJNxZ1DrF8Xh7eE+KB56OvR
         33o2Px8gT0u6CxWenKDdv5HjZN9arw0iOaBYe2oWL16RgjqVXrkcCVwL9FMYMa1gE2Qv
         nqZ95wTCrhSd/n2Su25pDHD7+nXUCMactSAPPQ4PdJBB35VUDKFwH9YABmx0EiVOGE6G
         RdPrUZMOhZQBL6OAlByI7NfwwRCWbaAQlOnVustO7+f+BynrexOkc6uVzTTukdH9hf89
         I4TITMQ443+mqeDl5ExNux9zuK4ETIHInUUoSJGASqi2EwY5e9DOa2xlVUN2Tzd4FYQ+
         s9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605972; x=1797210772;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=ajab6H7AtbzWHiCNn9c0iG6yc7Eahz/B6JlCuOdse5hFuuf/qX0d0+J7NWrCKLjZY/
         v0Re6ZulDSUF3do9FL9vmCMhz+8PlN6Q9cZfbs4ik2e8R31WrzuMY5oaon8R2axwuK4h
         Er0fLiyB9xY7VVyO9W3tky4hZyYC+U11aOrdPeCQqJsy3HHK5aZJYXxwp7YfVnIMm2d9
         aedBRQ9uIjr88vhKuQZL/+UWM7lFN5rzVGQMjIcC+3PAi4HUUwhHvW5WQ5fmykJgyZjD
         iOOtzbOl3D7w0zj3mtpgyYSjOXGRMJE8b+htZWa7zKKguhhmxyVev4BkXu9mI34Uoc3O
         vroA==
X-Forwarded-Encrypted: i=1; AL+hErEX53Vw65X/QJuYiUkRwU9YtcFKdG+KzvcA98ZFY8lqBoWUnC+EGh1tBC3SK187poLA/RvrjRA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHS46ihZXcimdueyXVUzHRty87JFGlML6TnP9VmY1nqH/K0N3W7
	f3n8hexuiykjvy0HGcjTgf6tzKcfyDYYCGQcDJgKd+wL3R4nVV0zyxaO
X-Gm-Gg: AZFdTZcWujxPGvVWDPgXGjbWKqaIHLBNjK/XhABvUzIu/KXnjRvICDJNyJExKYQCFH+
	j/HPCms/q/l5OyGwraJ6XJq8ibkJ1mr4YWm3pzj0OSwyInQ3/Q8jM8opxO27MmnyfRdnb3yH8Fb
	24vUYZUgeEJSUgmjdSjfTYt2lbTBWJr8rU7Cpu+mK78LYWjRyfwxBnGF4jp6vRsrxrPS9KTzWpo
	Rsi5nmnhc/xYRlqz1RiCW5xLs3kuk7qLr1VlSHgs3M/G8VOsAsIIGJMnTcEYsoS17Z+rm8tBJ9M
	IB45yilDj9ulXkug7i1MZykkzHBLxG+NA/oym+izCvYjSBnm2ANxGgu3K+dJ6bv6Ry5pLOCzKDV
	G9L3GS8ZsNGk4rp2SgIF93KVAJCB8kJuC1Qy3m71J4h4dj13DIDSDzLtYnNaJYfFP8nXVtuTI+7
	39U5H7MQUvaitokgzlKAGY0Ad7NOhQ1R3CxD3KHC72EoJFptTrOA11Yd1FP/tlYK7EeOk0Gm6LQ
	heIhpYlGB3g+yxswAYL5KNUQcdaIsXjZYSxd6Z6bz0NHqGOJUcEdz1AYwv/4KV7bgUn8er3A5S5
	Jo7vKaC/gaczC0tGe5XfZ4oC6DxypOVdTvvsuxFy+M+lp5fI
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8318506a91.18.1796605972337;
        Sun, 06 Dec 2026 17:12:52 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm19715002a91.6.2026.12.06.17.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:51 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <chen.wang@linux.dev>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Han Gao <rabenda.cn@gmail.com>,
	Chen Wang <unicorn_wang@outlook.com>,
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
Date: Mon,  7 Dec 2026 09:12:38 +0800
Message-ID: <179660593394.190466.17872207779697424679.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 01 Dec 2026 05:21:35 +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> [...]

Applied to for-next, thanks!

[1/1] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
      https://github.com/sophgo/linux/commit/3280c59d9c37d27f7fe0b327f1d54c9b932dc0c3

Thanks,
Inochi

