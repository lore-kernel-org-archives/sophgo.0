Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797934658;
	b=WVZCD5t6F2O4pYCfWo3+90JywnwxfFxaR2YwfV96qU4QLG/5WPKJ5EZvLPrxC7RQFyQC
	 a1Dm1VaN0Liw1shOR8SUxtjo13y0mDCn+9hnaaW+QsRaCmtTd4BaxRj+igYsfEWNXow3M
	 dxAM00uD4Q5ciPflYBieg8+kKNsgO+BsD5D8zU3hpKK6DGnhdJ+7wthlc9hRxDt84Urde
	 HddiijhbxjzLtyVq1F5PJo/qnetumJQlP2P7uBfG+Mu9IyoYaoxRejmO261kFdIm42a+C
	 RtKvTg9peJhdg4gN6WFgvdnA5wMYJPOBV6aN5UXR5g3aCvyqH/mXV20nM5PIFa0H+WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934658;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=z0TD41UKY3VZ+ytRtPIcpMllDz05PcKHv4+ZtB2u8vY=;
	b=cWlw0GZQLaEPPj9pT9KZeSl5pxMX6UnCOf65CrXDBX6+Xi6POQgLE4CTc0kxabQDeMM/
	 bJhufUtkX882e8QbXE3bWQppZSZh9TVABW5ZepoFkXwB7p7CCYrEK96Drv7oMyRT9TDlE
	 sFkF23dez8a6h7ZPNaCUsbK4qRx8mCcED3oVk8bCmgXj5OtHNutTz92rm4wQbYlC1TBXE
	 eRDp1gwDJvVMsAlob0o/8lmKIeT5fReeHVvJz+dbv8rLtlkfOpXqV6i6yfzJn+rU+BkC1
	 vU2wrwYDkbUNU9M/HmV0bzNY3f2Y5YRPhrioHvZ8sv8wN6F+FFnKFvo7USywLaFByIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=gxSlTnc9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16463606A334
	for <sophgo@lists.linux.dev>; Tue, 22 Dec 2026 10:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16463606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=gxSlTnc9
ARC-Seal: i=1; a=rsa-sha256; t=1797934641; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Irupcfsvj7foGJozjPyesDRSNxIhpa3AnWY+i3XzAnPqDpXTLgZUCI0Bg2z7TYqNes5iCT3yzbTFoHOpws7O1WDP4of4eqLFW/lj9g5TX7SCZ+5PLxmfHEpYloWsr0//o5OvqIoUQDObvETHrWr/KXsrziCYxa1C0rclxiAgD3E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797934641; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z0TD41UKY3VZ+ytRtPIcpMllDz05PcKHv4+ZtB2u8vY=; 
	b=JYvpDnnVmKmkyPC2APupENomWSJgnsU9z3RRBVJAtPS10o/tGFiUGHV6jq+B1mRzYq2jbK5Kpw26TPwO+kpa8URCsj6QrdyVNc0vhdrBpNFs14ISSirel27+BtOWw4GndKbUpqXlNLdJ/Hm8pEO78NrdqozAmncTYpBWZO9bX6w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=gxSlTnc9og535cetIH5dQk1RdzFKBj6fd48Up9Y+T5AplfgQ8p9pnW/pAkO55khRwt+RvABxy/qpnsQBx1XV8TfUBNNXm6U5LXX34GOGL2tvqJSXr8ppIs/NJ/BWMYlW8tPRnCGKTrWrm/pTujy+BB++aCOy3rIUrSt5mVHZ9nhVioxCeqKpM0xgLFIBeC4acMMlWP62lT1GGu2z6DRdl60a2Ij3YLsp4q8uTc8FHg8JzbyqX1LrEicKAbXuxULa6/U0tmiLG6Rmjiv0q4IAE8LP0fR5Zy/u4h1wd98b21Pz2v6aQjA6hstowYsvq4Bt32oqpCMd18F0AdrTROqJ6Q==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=z0TD41UKY3VZ+ytRtPIcpMllDz05PcKHv4+ZtB2u8vY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797934640344913.8679247583575;
	Tue, 22 Dec 2026 02:17:20 -0800 (PST)
Message-ID: <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
Subject: Re: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT
 supervisor timer compare registers
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>, Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>,
 Inochi Amaoto <inochiama@gmail.com>,  Paul Walmsley	 <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou	 <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann	 <arnd@arndb.de>, Guo Ren
 <guoren@kernel.org>, Daniel Lezcano	 <daniel.lezcano@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Peter Zijlstra	 <peterz@infradead.org>, Chen
 Wang <unicorn_wang@outlook.com>, Inochi Amaoto	 <inochiama@outlook.com>,
 devicetree@vger.kernel.org, 	linux-riscv@lists.infradead.org,
 sophgo@lists.linux.dev, 	linux-kernel@vger.kernel.org, Yao Zi
 <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>
Date: Tue, 22 Dec 2026 18:17:12 +0800
In-Reply-To: <20261222-rational-cassowary-of-influence-f0dd19@quoll>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
	 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
	 <20261222-rational-cassowary-of-influence-f0dd19@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

=E5=9C=A8 2026-12-22=E4=BA=8C=E7=9A=84 11:08 +0100=EF=BC=8CKrzysztof Kozlow=
ski=E5=86=99=E9=81=93=EF=BC=9A
> On Mon, Dec 14, 2026 at 05:58:59PM +0800, Han Gao wrote:
> > +  reg:
> > +    items:
> > +      - description: Supervisor timer compare registers, one 64-bit
> > +          register for each hart
> > +
> > +  interrupts-extended:
>=20
> interrupts instead
>=20
> > +    description:
> > +      Entry N is the supervisor timer interrupt of the hart whose comp=
are
> > +      register is at offset N * 8.
> > +    minItems: 1
> > +    maxItems: 4095
>=20
> Why is this flexible?

Answer to both questions:

This interrupts-extended array points to multiple harts (roughly equals to
"CPU threads").

So the entry number depends on how many harts are really configured, and
because each hart has a integrated CSR-based interrupt dispatcher (modelled
in interrupt-controller/riscv,cpu-intc.yaml), each entry would point to a
different controller (unless if this is really a single hart
configuration).

This binding is nearly equal to timer/thead,c900-aclint-mtimer.yaml ,
except that it's for another privilege level (thus dispatching to different
CPU INTC IDs).

Thanks,
Icenowy

>=20
> Best regards,
> Krzysztof
