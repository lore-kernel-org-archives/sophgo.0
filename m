Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016101;
	b=PrvaW9sgreruRRjCcP6b1MXAFP++KFx0Ua0yf7QSqDqG3NJgLjgtsp41Ywmjk3HMokbT
	 6mNgC2+qRIJgSJzynvrE7YSfHpAoVoAnhqRxE1jOdWoEaVbmQlM1N540KwQOo/uxppFJh
	 r+XOkm5IA8AEAlLTL0odQuh0XTPURNEZxUDdai8v2DYdwkzQBevXN1E0YcRGIVy1nFHQi
	 deAQB2p9S9GcvtSiJONUXaW2G8oI5qyNVrNcZigICPmTGetMr0E+NW/X+9ZeSL6QFbMcE
	 vszOsP0AI8ep8VXMxUonC4BzGT5yhksc/8ZGa0HUgi3z5pIA5B/T+OJwHLZj9E9BbxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016101;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=l1xwzK0xgZu/whGoIWpsQqDD7rCqm+d9H18H7BronaM=;
	b=290rxAP6sB4Zo/wl6ytBhAhByljordmfA9dsySTw9jJ7cMFxQfhGeSKVwJCnpmV5C/gR
	 +483s3yFfe/EtDBU0gjIe+Cg01PAxeLahlfWw4HZWl9v2tGtFWrwvPGmHBfNweZEYL/Ci
	 OUyXkOzL8utYvHeZYyFkDIPu9idqKq6P5kv7lFDJjZJ0pUK6x0pLmXiC9Nnat/PsvD2pJ
	 8YgqSrh+/ZUIu+OMMWLsqYTYgR/5w3CEa+qRpS9V/3LxEhWWErmTb9wZnkgkp1IfrcPxZ
	 CXxKFTcZGmyIBc8Cpr9+Q0NNY9S8sREi1nZJz+jx29ajA5eN1yCpEsYtTRkuXBisS+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=cRkHYJTL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DFF606A31A
	for <sophgo@lists.linux.dev>; Wed, 23 Dec 2026 08:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=cRkHYJTL
ARC-Seal: i=1; a=rsa-sha256; t=1798016079; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FMf26qJvKQFpgmEansCTZsZAgoLkqF7zEMSVVZBhNMAVWxZdv7Sqgw75tCEEW94t/vYSS8a5PUDGn3TMyH4aLoPi3LmEr8iqDe37kHDq44J569lOL4iB7KLPEpABJ5zyP6Qd3QJUPqbyNob/+Are6LI6WzBr7SR8RpcoAMsXUWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798016079; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=l1xwzK0xgZu/whGoIWpsQqDD7rCqm+d9H18H7BronaM=; 
	b=hzo2MFmHoJa0nMrZzsj+i8ds99nn2YSyJypterVS29Ew28NbHyVE0f+MCcAQ6DiN9J1MUmp58AfOV7G7fDIQ5fKxo6oM2Vmo5J0fDEHxhKrPm+VrZmq7tGpVlxEOEAfxXn8LMjZJUy6eSSuHLZxMt2v9doAJ7XYs8CqCX461zfI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=cRkHYJTLlCu2KyTmijoN230VDabdKzCfP5If//oU9Pf2i4O0GRsns8CvAtM/Y6OJCEmictV4GshxOeYKG8axBYinEpKAhfgd5RGUtXOQd1k9MKemnIC7hbfe4SiI+XyIxnErcQy8Dovq/mLf6YW5I1irTBtKeBmIorYGYt4ptEf1jTS7IXaoATuX0osGYnVPJSOu/lxgYxHNbyRuApkAqP8zHO6vAUVBh5QYpXEBEevqlMHNCbRva/D41kbdnryzMXpk6MfaL44ATF2NoSjdtTgtA93ICkretyiqtfg0rAy0tkhDlRH2pG8L1va7uEMx0ashPBFVaGr2L89yzHghJQ==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=l1xwzK0xgZu/whGoIWpsQqDD7rCqm+d9H18H7BronaM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798016075191288.839104016732;
	Wed, 23 Dec 2026 00:54:35 -0800 (PST)
Message-ID: <bc02474e45dab4958027e6cd692907179178b387.camel@icenowy.me>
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
Date: Wed, 23 Dec 2026 16:54:27 +0800
In-Reply-To: <a27220a4-3f80-4fa7-a3da-cbdbaec62390@kernel.org>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
	 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
	 <20261222-rational-cassowary-of-influence-f0dd19@quoll>
	 <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
	 <a27220a4-3f80-4fa7-a3da-cbdbaec62390@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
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

=E5=9C=A8 2026-12-23=E4=B8=89=E7=9A=84 09:09 +0100=EF=BC=8CKrzysztof Kozlow=
ski=E5=86=99=E9=81=93=EF=BC=9A
> On 22/12/2026 11:17, Icenowy Zheng wrote:
> > =E5=9C=A8 2026-12-22=E4=BA=8C=E7=9A=84 11:08 +0100=EF=BC=8CKrzysztof Ko=
zlowski=E5=86=99=E9=81=93=EF=BC=9A
> > > On Mon, Dec 14, 2026 at 05:58:59PM +0800, Han Gao wrote:
> > > > +  reg:
> > > > +    items:
> > > > +      - description: Supervisor timer compare registers, one 64-bi=
t
> > > > +          register for each hart
> > > > +
> > > > +  interrupts-extended:
> > >=20
> > > interrupts instead
> > >=20
> > > > +    description:
> > > > +      Entry N is the supervisor timer interrupt of the hart whose =
compare
> > > > +      register is at offset N * 8.
> > > > +    minItems: 1
> > > > +    maxItems: 4095
> > >=20
> > > Why is this flexible?
> >=20
> > Answer to both questions:
> >=20
> > This interrupts-extended array points to multiple harts (roughly equals=
 to
> > "CPU threads").
> >=20
> > So the entry number depends on how many harts are really configured, an=
d
> > because each hart has a integrated CSR-based interrupt dispatcher (mode=
lled
> > in interrupt-controller/riscv,cpu-intc.yaml), each entry would point to=
 a
> > different controller (unless if this is really a single hart
> > configuration).
>=20
> So where in the schema did you encode different interrupt controller?

Is it any facility to encode the enforcement of different interrupt
controllers into the schema?

Well after checking the source code of dt-schema, it looks like it would
allow `interrupts-extended` when `interrupts` is supported, so maybe it's
okay to use `interrupts` in the schema.

>=20
> >=20
> > This binding is nearly equal to timer/thead,c900-aclint-mtimer.yaml ,
> > except that it's for another privilege level (thus dispatching to diffe=
rent
> > CPU INTC IDs).
> Well, your DTS has the same number of items for every device, I think,
> so I do not understand that explanation of variable number of harts
> configured.

Well, I think this is because only one specific SoC is currently really
tested. The Xuantie core complex do come with multiple setups, from 1 cores
of Allwinner D1 to 4 cores of TH1520/SG2042. It's even possible to
replicate a single-core system with this interrupt controller on FPGA with
the open-source openC906 core complex.

The documentation of Xuantie C908R1S0 declares that the maximum hart count
of a single CLINT is 256, although this seems to be only a theortical upper
limit and no systems are shipped with such configuration.

Thanks,
Icenowy

>=20
> Best regards,
> Krzysztof
