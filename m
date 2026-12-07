Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605975;
	b=SUndWLd+KjC97Ao0xXUPuhvPAD/IuGyc5YYmin92pIaeDHt8HXnZRAnHuDKMVOAPTDQk
	 Ejl5e0oYWhEFkgXfUE5MGvI6EyTcKdocJSJe/VKfSkFve0Vwp1y8SJdES71CfmhHxiRy/
	 VmEH/dfyjCTLzbzntBPBCeuEoVJzpc/7zmP31I0Bk1pSym519n0u+1C5/zBJtkfy/FSZ9
	 Iaijj+RGswzPkmTsfxMZZX4ZqPvJZeHrH5rYemZoVh+WpXAAcBFv+LqIrAbZDjOEwDm3q
	 AgVdljFJCAmRU1pBr+vntAPOHQCP9xb9Fx8XG5ocUVbf4Nv2WLWbl7CCjREM59i70bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
	b=S+7cj3P2VgzZ0UrxJwTSzmAYrKlxxboEk9p6gPAbiX4l6SNZbkWAZKNL+22G1SwgGpd6
	 7HY/j7vLPUB8XQFcHSw6PnSIoPJk1rGkujQH9+KK25APUxDGadWBqMNrsuxEIzrVqcsme
	 O2RFfeQEwU1IbXR+YJ/uS+4wF4CjvjqQKJk82ID4l5hkOCjJMFLffBeyyucT8tu0Q3XEB
	 +ucR+RIKrKHUEbcVO8F9RPMLMG8IjcvBCBFtODvCq4AF25N7PxatYIg7ZrUeuGfARWvDT
	 yCmznyO5g+hbCeRqvWdZmgrwhaAWT9EAiOyrlwbc+0Vjvmx0vgk53NricDMaSTBYqeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5ESjl6D;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0E0606A322
	for <sophgo@lists.linux.dev>; Mon,  7 Dec 2026 01:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5ESjl6D
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso265898b3a.2
        for <sophgo@lists.linux.dev>; Sun, 06 Dec 2026 17:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605975; x=1797210775; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=O5ESjl6DM/iIlZ/mRR3y0feTZcjOkiWjlzKTcTeLy7o1UXh1RVzyZsH+VxBfI5SoBn
         /s9KkkkZJMZdLU7wLPYCrXSvFV06NJWpxqL9dkT57XzbBv24waYAUCLiomIa4BKcYPi9
         jqozYJWTMVDq9zqGiZTg7evz4JAl92wG5AsxfLF4YDnWBLkUFytCljRS2jokFJNhfKWm
         Rq5YkdIu8CbIWzzSqBUMZGDEUoPqF+hCAPQPn9chWztD55oYXmYEJQ5ih37BjGLOmV08
         HUOmQw8NovaPbKyax2X5jlaLOe3hiIdmtpSJzLgxtoVl+8ymyP6YwlLIAxLNl4/YG/6m
         zS0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605975; x=1797210775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=umV83Bbd5NZLbaf/j+eypobTTl1uBKgMeuQ/5KFd2ScW/OMwaGUbcMe6ZuAWPpXCyL
         IJRCI2jcjHYvFpKcBcFAJzOOurIJIdg2aV1GZc9IkTzydzkzI3n0FsdM3OdGltJEqxAd
         QnMKmXscb77o6yeAxCub1aoKrvBUKpTzbnpu2CrXVs3xL/dZdKRuvxTuRi0Z1q8XvRBn
         +f2fTsRrPmakNWvXBvAFHUe25x5BvYV1CeGLfm7twvwbBABYTpEQREHBcS5GgbS8/hBZ
         HgMp93mXS0kDuxdqVUAtOtlphf+dYZ4MlpiAZE/bqsXXHzu/CmftcdTFL41SNA5xwkqX
         4Kvg==
X-Forwarded-Encrypted: i=1; AL+hErHIAIwhrith4L1j8uO+naqQgRjKprnh8h0PaYc6qzR4i5RkdavmVtEZOWpXX3+4XzfhVA1vX/Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVCOEtUZCi8+wLCHm3weQ+3Xz1/yxXzeWyKqwkJw96mRBcmb8i
	SU3IBjWL+nZ+plB/IG5rhCg2ZssDywFE/7gJn6Eyb1V9fOVs07orpvygt5lc3g==
X-Gm-Gg: AZFdTZdcAFjY4vl7SfYUCU15Y9AyEvAXj+lrQLbQfk2wSDvKH1Wyz5F/IM6VNenGQbW
	nYX8QI7keny9Vq69byOp0IBffP5GHqZWUY9IlMNltAA9+GpqRRqQQmvoftHdFwC5z8Fu6B24sSh
	FtrDYHm/A9ir7wJbOpgOOM095v7G8c61gIzEAWmyU9fBBhelgvJedolW+jHYrcad8FRkLQdbQYM
	A9i4SJfpiZg+5x8hVA2G5gimirdg2oluu3o/oCGgyuC7DBHCmOfdbCccD7l5eMsQ2OIBi5qtwgR
	lHlqb6gVRDB/5dztOX30zdivwCSIaz+8PNu5nRQKc5BUG9/OQ2Vq5iukB8+Mi85OQjJzQaynNeK
	JWr1mMxMCuGIDLyuNG19UBVNCUqZ9D473bTxvpbREJC5npJhS1H6K9Tm//M1oBEG19ooa6mHMqA
	RPFXvWAp7fhBUZK7YDzcJH3RwEyNVv/uHUpkhiIxbMaqCTR3AkNqSuQIJRgPvZhMOJCOQnrAicQ
	hI2wiyGfc0VZGMr920UspeDhiUKaeQsI+Rya+FHwb5h9YGx0IVrLRuuDB4mUDpbfISUX06L87mJ
	LW5yIQ6v/veGpVI5f+d8/p4F3T8=
X-Received: by 2002:a17:90b:5845:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b5e06492a8mr8515373a91.19.1796605974816;
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm19095264a91.14.2026.12.06.17.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen Wang <chen.wang@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Hiago De Franco <hfranco@baylibre.com>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen-Yu Yeh <chenyou910331@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	sophgo@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: sophgo: add cv1800b ethernet support overlay
Date: Mon,  7 Dec 2026 09:12:39 +0800
Message-ID: <179660593391.190466.10874045366777541106.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
References: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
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

On Wed, 04 Nov 2026 11:52:32 -0300, Hiago De Franco wrote:
> The first version of this patch added a board specific ethernet overlay
> for the Milk-V Duo. During the review it was pointed out that the Milk-V
> Duo 256M already has an identical overlay, because both boards just need
> gmac0 and the mdio multiplexer from cv180x.dtsi to be enabled. Instead of
> adding one overlay per board, this series makes that overlay shared.
> 
> 1/2 renames sg2002-milkv-duo256m-eth.dtso to cv18xx-eth.dtso. Only the
> file name and its comment change, and the composed DTB for the Milk-V Duo
> 256M keeps the sg2002-milkv-duo256m-eth.dtb name.
> 
> [...]

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: make sg2002-milkv-duo256m-eth overlay generic
      https://github.com/sophgo/linux/commit/fd3586faa44badd7feb50e52d9dcff06cd8ce2d6
[2/2] riscv: dts: sophgo: add Milk-V Duo ethernet DTB
      https://github.com/sophgo/linux/commit/a7bae38bd696f084365425ae57cd120355fb5ec0

Thanks,
Inochi

