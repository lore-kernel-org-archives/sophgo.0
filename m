Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447125;
	b=tKXyScmzb8bO/Y/vOcCznX3Jc+nCVzO2iq2n9dCxTTvm7ur+MtbIZRNBtsmVWTXGIteR
	 Q4vhf4BTuSfLkLMB2W3aJZ1xexwa2ag8ptd/9a9VA8HSQTxcRHLVr/YsMYqzVgh35QXpr
	 B5TAKkG00J22GslXFF9PMffLzVt4emxHj2AtOxWxSm1hPgdAl4JGcChp2VX/xJ7r086rZ
	 dA+hxazfJB2ZCcuwnHKbHN5rxFxdhFTGlZYvcbLqvZMyYq95nuyyg8NW+uK1rpTblIdN3
	 YzS9LwoXan4YC0qdeMy2uSamcJSFdGOsEtKbgeZgxPB/1F5D48ZzgCOF/7ldzwr1fHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
	b=D/RTgTZMW6SNXu7WsAk5B+P3yBKXak9ebxD8CJ8GdX89lGtX2CD3dOqILK4o38OAa7lO
	 D1hiFX9K40s1EnnZ64l+mcix1Ad3UFRQ1BBQkzXDeXzOLMOPf9AFsty8s5mRtwqm4WcGu
	 /56qfey6pMxaDKwvi6TizOj5auZnaghwL5ICXev1cm9X389/zh37VgSuEyFgg9pTlP3z9
	 gckU95urlFVu6mwlGU8semlGYG9DMCfFDe88v2yna1x8RcSYf2piLjjTZGV99ILEbl8gO
	 59CQF9N+HgD+bcIxKDrC0VLKwn8jYhpYadhyOovfqkAcIrcgKFU0yg6jms0Ihod/ZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iK8QG8z+;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D088A606A31D
	for <sophgo@lists.linux.dev>; Wed, 16 Dec 2026 18:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D088A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iK8QG8z+
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1027780a91.0
        for <sophgo@lists.linux.dev>; Wed, 16 Dec 2026 10:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447124; x=1798051924; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=iK8QG8z+T8ggbq1EW9X9l0HC1tMWh39CL1/KSQw9/tDMFkp9l/ecDuhv+9YwjiH9LN
         T1FYFiqZAtd3ELTsmAsF7EVzC5ZFXbCCUaYuo0Oze29IzNd5MUrMLo6+tg+Rh5PanEVH
         BzcB1qw6Dzfu7ok+kGFirDKbRXy4t8s8xVanFhck/SpWQeRXTaLvL/YXth+aC4HidDZo
         BuU1IHb+W/cjFSszpW83bbzGXg4gqpx5+RdTuXZlqPVnbujR4Ln8jwiHsKztbo1PcEyS
         DmnlMgDMVT+tOcTg+FbP+XAYkLumPuv1Hm86vMYNxtbdmVLd6483lrixYWUeKC+vIY5r
         /RlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447124; x=1798051924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=W8HeEabwQ6A1rYF/cBgKYi0S6PqGtxMVGXYBXb3gzzvGQbchwgPacyWeDNEzy6JyTj
         szmrMYVcjTm4IiV1CtQDBNrZxheEJZdG2f8vC7iOtB3sBmr9uz2iF+dRyVbTGSNWV0eW
         5busS4tr6natILJPfwbJcFnIeGQ6UhPBGj7+wloOUkcItSA0sIOPfuAmMs+2wO3Neqia
         qmwfpu7/8IK2cVYOqPalHhGmBCRIVNEJrD7uV2yTbbWxqX7A3lXHZJ1u3v7La13qGtHg
         a6HXN3mLRydMD9fzZ1zJiObLknMB6vLvrbm5la7n4Ydy58a/KXfAvv2TWiKouWM8Asl4
         StSA==
X-Forwarded-Encrypted: i=1; AL+hErHwqU0f9tYz/3DtejwA/ixSSaICDyNQGkkzyrTN2lOUQsasQDhqJOQdX/DOEYrEh/CfUwoaPkU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHlCyTpn5Vo/WrlZzaNRIWbYyT6uG+JhNqzh1V6tXaea0oAS+x+
	cp0Ro4AVcfOeAxIOtcQsZ7Y6b8g7ax27an5SBcVaQm1A/jfAIH4jRnbu
X-Gm-Gg: AZFdTZewD7S5SaOXHbqZbwE0wlS0+vXZ+PLlPMk3s0v+OjBti0WmVDboCuDcSQGVSLg
	YNPVuZXZsEcQmBVP2kyhUxNO/ThI19YVSk3KbYd5doawOqbtPZ4GV03c4Jn6SCjXv46ucCPrMtu
	/MiSgmLYxaKFa0oDcwNfOSDSmFLGj5kjmiwyJQz6gW0AlvdOMlgijORx1Qqs0lGcPmmI0RYTEvk
	DvdC6Buok6zR5MmH9F9BAcFv2eNanwqd0RYhN1RM15V03zHK4xpdlXcHg7T6Y0GDxrJPYp5Xer3
	F/oXvqydq0PkBt01dFm2j0UTJlCVk3Xf2qZD7UKbQx08mpHnCtE608DQRKI5OD+4UX24fxGVyjm
	g9CGIF5EAdtPCVwZGjNjwQtAdcE+d35MmVJQrJdb0WxanDQCrS/vuXEWBIW2ybvOho2uPrgL0pM
	2tCYV12ophKN5m7beXU0CQQQifeqOM3yLsmOUme0P2Z4BwTHQNRoUhr5iljDzHRroDrXK9aSUYn
	VMnn54spSs54QjXaNmvGIZdZ0mGE9WnVVyq8QY/Zw5KiTpu/KlxOWFbzuOHsCBo2A7fc5DnaHtV
	pK9KoSSVdylPNeDY1Jkx/1An5AfqvUSQWAWFnLi6se9DomXoG53wsnf85Gi+eROd2so1Qf5tRSB
	ya8VKb8pDhRyhOsN7pjNSifI4
X-Received: by 2002:a17:90b:4c43:b0:3b9:3017:2b59 with SMTP id 98e67ed59e1d1-3b94c9e5f54mr2935592a91.59.1797447123677;
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm3651637a12.23.2026.12.16.10.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
Date: Thu, 17 Dec 2026 02:51:55 +0800
Message-ID: <20261216185157.339088-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216-skimmer-blanching-56ef0d77319d@spud>
References: 
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 18:16:55 +0000 Conor Dooley <conor@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> > From: Han Gao <gaohan@iscas.ac.cn>
> > 
> > Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> > a dual-socket SG2042 board from Sophgo.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
> > --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > @@ -50,6 +50,12 @@ properties:
> >                - sophgo,sg2042-evb-v1
> >                - sophgo,sg2042-evb-v2
> >            - const: sophgo,sg2042
> > +      - description: Boards with two SG2042 sockets
> > +        items:
> > +          - enum:
> > +              - sophgo,sg2042-pisces
> 
> > +          - const: sophgo,sg2042-dual
> 
> Does this actually serve a purpose? What will ever consume it?

opensbi needs to consume this node.
In dual sockets, the time is not synchronized, so opensbi must handle mtime.

> 
> > +          - const: sophgo,sg2042
> >        - items:
> >            - enum:
> >                - sophgo,srd3-10
> > 
> > -- 
> > 2.47.3
> > 
> > 
> 

Sent using hkml (https://github.com/sjp38/hackermail)
