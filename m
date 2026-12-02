Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=fDx1/RYPK0bv767WhxTY/wjk33dL5sBswfYK3EstgM29ZjSTv3XZ9/4y+S9BqcyXCZwk
	 CqNtu0aHuXHe2rrSwoahyFGKiMyQN23Xshsjrm6fV2eUnG6129abV9/LTM/QWUqqI/eng
	 cvRYTtm5fzHc1EmCaSUGRSkVBqUAaKHaJuEr5AgFAYCOo4+x9TIkdAowr1u76+gyfbnBp
	 VTEYoW0u5OHxnTJTaNRrSeiy0cgciq+W9NG7CPOXhTA6HK6iFLVkgKNpDEjg+byV74Jqb
	 SknX/yNpeEUGzpyuhpwOSTMKBUBCak9aTa2dBsnR9d6/QZ75AIHXllEaovMrNT7uC4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=hkGwJQQc9Z2fUECcqV3iPQZGd7b9/yfF1Qy/6wrALKDMMyVy8yYOK7Ik8I34jxZyZi88
	 sgrOPARrlSFv//SgFIirSMEQs1Nzm2SorALAi4SiAUb6B5iXuUc6w6KQgfUcwcqkDpadp
	 7R9UCnduoE3abLxAPSlnMr11R4fq/HO0naB6XQ+y2L0OrFiW0G59wV2OMQ373tW6t+nR+
	 6Y3DFvj8kd7lpbz54ZOenCza7/NbNYXtrJnT42fPae+u9ANUUbPvysvQZaejfuSVvZZcy
	 Wc7eiLhgb6HsTesT1MhhzNxfZMnHda7OMAj1NwQyRIzgBngBM89TYl2Mu2s4cZelDng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JLoNboSm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A0C606A330
	for <sophgo@lists.linux.dev>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A0C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JLoNboSm
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9496577d4c4so1463569185a.1
        for <sophgo@lists.linux.dev>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219060; cv=none;
        d=google.com; s=arc-20260327;
        b=DS1EUT6RI+G+96zlcosqdN6/YabEJPC+xyEjzgMG/bEXd+uZZqUzOQ5ZlsZ91aEIBl
         Wx6ZvFBJJZTDWr5UJ7liMdHFw+W0oYOJxTtDDH3WGcqQvygUiOUwFtzJU+0N8btD6Pkj
         iufBFHvCvQsvyYtwSYKdE/h8HQx2yJNhCFgdRnhiCmzU4bzemAqKsvh77MCsFa92X1KK
         lFpWSPhIrk0ZCnGeYO/gGetn/e0E4i5RHsi8IseYR7Y+ScfX1Ji2QK0KyQcTxqxaW4nP
         1hgamPGH6FYQYCRXUr2uHl/0OpYcG4kEa6eX6Q53RDyU/swm3Y8VioDK4bmcy/UcReLu
         Z8hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=WoOpsNcM4gYaDXrxxSm4S8EAup41iRxN4Ue0Dt5KA/M=;
        b=myG728yDe8GX4L9fL6kwlPjs3igUrBGPLQ8EFeAN+GF8K06p4j7FC/gLj43rNlVQRY
         s7Zxo+dO4yh9UiEPNuHG6UlnpJTDqkiBq9I/eHG5fo1hxoVZBaBQfboOT/xIJn5lLlOz
         fRyAc1SZTJ9yTtURuIKNtP7A1Q/Fp5ye9Z3w5sJFLei74lKlGjoSTsgjylyH3YCmls9J
         HkwGNgGiO9V1UkYDd8hAGhj8yiEr6cHAIU80fxQHO6y93/d4WVkZ/dBx3L+wZRxTsBeg
         HJw9B1I7jO7glYcskOYCC7KOKA8qEo2fyFzR7xSfPlq/WgSTHseUG2lSkOuVoXKqVX+s
         bwpA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=JLoNboSmEzPVzVE0Q0quPYhPs2fbQD8NjCo3qnHiHEwCI/WBxrNBQMHD2uEsXcNn2r
         X6sVyIy3EvO8a4wU618pOpEo+/k71zDeetFbzwVgb8+FHOYo+F9Sh/f35AXmZJQOd2UW
         iiJ88H3CMij4JKayWxciht+tJ+iLkFmuH54myRhz5KcYqNuFb13mDN91D5PE6ZOpr7OL
         U+Xwi5UN4UUOUikix96SfTuU4MBwqcAp0ACkZm3wkhLIRY+iiZDdy1oUbLCpg7W6jM7O
         DkK5WfjGubO/5q08eMwkWmIsM8g+hbhRPRxeveIB1IhQEpu+xuoMG3q//RBl7QUCnMYI
         29Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=XFAmCy5fsezk8u4tDi95Y3PHD6YUutmLX/FRrV0dZ6lyNT9AZ+tr57tDYfau2GdbwH
         EiZy8m83AWFZj27X87uIMpQOSMCVcP4HKTzGOrjUZLEht3B2PHZWhx6B3vYCtWxyrrX/
         MaoqOnfb58MiVfffZeC0uSPUPhqs2P5b4sPbhWLUbtR7G67L7kirWr2VEP9xAgLTqK9t
         rWfzBhsJ5iCc1eAjvCslssBtnXApe7fhU+e/QfhyxDtQcIGrqIpXHzbAtFWy6AabDcEE
         Vo4N/3buux4EeF98BfX45qymTUv1WZgbcBpx9FZxmyCOl6MIo8yE09l2hEXeETMtHO08
         nNNQ==
X-Forwarded-Encrypted: i=1; AL+hErG1XiVSK9Nn05ncpqhn1viGGb4ZqgcgAPCLkEcyYt2SfUniZ6ITf8qVJJtq21tj/torcJI1PVU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+0mjrqVLb4lmzQHlxs38h1g0bsYwNYarB47iWTCuzQFdiOSzhD
	MGU45LyzMjA/kzu20HJH+fzuyRuhPBEKgZA2Jfdfaq1eu3Xff8h63NrG9obmgNBixeZgYnkHVuO
	/Fl46VFbsBM1d58H/A16w/m+WD43fCx6/4loxhLLi3g==
X-Gm-Gg: AZFdTZeBanBG8ja+9droVrCu2XmZ4K0ObQTpzlGBpfw7PEG3GKMWSqkcKfO+OiJQtUv
	jK0uzvDfnN0k1HuzGDkTPvJlautD4/5jygCGRjZcRjBWs4P+FKniN/rr+790H1H7Fd5N5xAaJ3R
	w/g/yQfAEgVo3xEE8Msg2yxDL1RT1mt4uXGZgftWaTcqv0qThG8xZ6Lhn899kKfC3+9quH1P3jQ
	Au0Q4OZk9i+5WmT9WGt3GrDL7n8D1TS3OZjhK+rxc07HSsEtLb4cigv4i6HWv6ElAH6gDzMZq1H
	ClLjaHgUiCvz8BqzN3e5IhruxskAC5UE6BH84PawuNynNCrwpggxapHpH0bzjIEpFPj4tc2Xy94
	ubpByv+AfBzhDWyaclxBj1H8updJUKJEhgGAtamUT72STp+CA1jB1g7jVJ9DyuPSwS0fYrQ==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
