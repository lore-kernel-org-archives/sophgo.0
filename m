Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605970;
	b=xfiYGOiRITHuuyNB+ou3/Xs4CeCJwjq1LxL5n7VJefXvGpyL6QoEnI6qiUneQ6+wHvGO
	 UhO37Quuahgp9byN8fMCS/hrwcvZ52qi9VQku2Qg3f8AIW/sVDWcK9vFFQ1jD6rssVwz4
	 NhjaRVG4weV2/sgszx3QuajuxajEPg0/tAxOUz8LO5JR2Bjj5HRxocskXIrIp/hFxEqyX
	 i8U7wuF6nY4zcwXrKug2HdylCYPtZgNOgFakY6MFcJypplE8SqpPc187kYWxVZ/EyCf9I
	 e9XXH9bCLZZxpyNsnTO4shAo3LjUehu7VNzFzfqXfyhzUplSPw6d4y9y9eaA5DD3haw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
	b=sOPKIcX88SXCcrW9/X116CawUo/exlcf8r5AomBHSi1FWjLnCCJngMmRU88OQS0o2qar
	 NG2jXfXC7Wwd1iJp0HN7xEKCCuBhnGNam1gcY/6+xxC/mdBE1iYtltYvywYdBLec6B75O
	 7bvhV9eF3xSFR0tGaWpikoU1l/zs5sKWtyREITMF+sYH0h7z6E7FKqVtXyVpmJGVrf+x9
	 +eqAfV7pTXknIdZKIWv+qeD/Y25EaiHQz40ZMdSQ2xm2K4OUfFfBq1UsspMgMMr0r8Ou4
	 UiG01FjPxV1C+LWo1Cr0rZ8aYNwt8++S0NExQEKLF5ygvy3ItDjBbrpeTXFe+bRxe9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZahdoSse;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81ED8606A31F
	for <sophgo@lists.linux.dev>; Mon,  7 Dec 2026 01:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81ED8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZahdoSse
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0634667aaso20932525ad.0
        for <sophgo@lists.linux.dev>; Sun, 06 Dec 2026 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605970; x=1797210770; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=ZahdoSsemo/RF/3PIzH5zoI4Kr87ERGIrjJySZm+02lEBgLsOcdrpb/wsJPRIQ4yiY
         0Ch1RDKEZELRQuFoLcprzPi83iufYnzUzZPIHEIt6f8UsdfsLGuc9rKOWZye52CXfVYR
         zCDiM6PNru1C3vW3qrYV52hTS8qamQKcUAMXzbEQGkAVoBjQNNAT2g/5BYF9gVmeg8mB
         CWAQ9UjF55HSY85gWOSrZxNZehKjuvBpRCKnhCvOAhy8Movsw8EeEZ8ZL3cqe9dgRl7+
         RbTwQFjFLR0JccRRJTe9UyjUsfrH5vnI8Es2wnPZQxmk7R+SdfEYWMpEdhWfFWH1O/A3
         dlAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605970; x=1797210770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=VX3MnZ6vcnrZg0XjnJKS1QSFBH5gAHAHcaSUwzYCq/fQvO1ESxpDfStuQEtmvIdB/p
         Gj/hmRGSgArq7tvnfcyfOF98F5hJGEFdq89tDOhDqDTNtgQYKCk62boynHh/dRyZh/xv
         31Qc6urEt6Gz/BgVYE50ihcLig5cC3X1LF1R1oGsgvJLaF+xURQ9LsioXUDe+LA1VuOf
         WA9LYmHNkdUJ9icviL07Dsg93/cCt4CQAhl9XpCy+EzQ2+lGFXS9JNerW7P/aB2QAVlD
         ouRrKJRKtYkA7JX9FddLBnmzF7IJBEfgdSOSrf3N4zhQzbvf66qUaPNL3PDMxX4SsPgN
         t9fA==
X-Forwarded-Encrypted: i=1; AL+hErHoUQDSNSxyHXh5k6QS+XA4tTQYu5KGiL2j5Zg3qkQm7YF35ufQce3PptJ8tRS8dx393MqycRc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEbHFW8IQERwpj4L80qtAV/qweDQItYLCmG2CfKMkN3/A13AAUq
	bSCCMfk8AUO8/P6lwjQW0U59XsM3ihwxu8BNHmX1Ur/9UyzyUukZ2gjA
X-Gm-Gg: AZFdTZcd/XimmgdoR4u5whcViWlt7KMphNz8JK1J0Xmc/+WtswXut7XG1UndDHhviEz
	mu09C9DiYWnvM/qx4MAyNJv5zi+tWMSxvrDmvsx1owOffTIjTuMvZrILsZBPFQYG3RbLkz8Wf6+
	4Gi+OEifkdBPxWFx4h481pxu/dVn2ii+pNBHxXN6hMm0YAAH0zXwsaSlR74ozd837U3teriT20o
	/kvOuBKMqZMiUwkgWSqbeQkheaj/Ayjfby8+O3khgjA47qWtydBSWMxODL0zJdPVflddoLXf9w7
	y6CuMwxkGU+UWEwR7Jg8/hw/pSOnN0AeHL36AE+Bomed+S6QPJMIOMDuLznuA8dTp8dnLdnBwXk
	QvsVIagjmPaj5htssNcin/t7tl4+tKoe2eqGEzTjn1U0aC9KfC2o4OWahi61JOMyMWMzLS8QzJF
	FpA3VRsPtIfdnhePdoMPYXS6uyQAvY8z6pKBIPYSy+1Ouz2AFuXiptKjuNp2Jgp0N/9YJvyUT1B
	hfCxT/i80sp49n/bUIiU+oQfsukEdWvi/34ayrT0POmbSnenSu/LGCBDiy1vMR48fxPKZL/STtx
	LO1EuaQvJ93ttmqoGLhPPOC2p68GTdTG8y8zM4nMLJ3TC3I7
X-Received: by 2002:a17:902:ccc2:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f1ba05b81dmr58746435ad.3.1796605969821;
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm40918225ad.43.2026.12.06.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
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
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1/v2
Date: Mon,  7 Dec 2026 09:12:37 +0800
Message-ID: <179660593393.190466.4785475451437212946.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
References: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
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

On Sun, 22 Nov 2026 21:33:50 +0800, Han Gao wrote:
> Both SG2042 EVB boards have a PT7C4307 RTC on I2C0, same as the
> Milk-V Pioneer. Enable it on both.
> 
> Datasheet: https://datasheet.octopart.com/PT7C4307WE-Diodes-Inc.-datasheet-180988416.pdf

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1
      https://github.com/sophgo/linux/commit/c6f30c2efce67b24cd9fa6a45d171e1877e301a3
[2/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v2
      https://github.com/sophgo/linux/commit/78d7a045c43035c1360cc5a8280a2c77462abf33

Thanks,
Inochi

