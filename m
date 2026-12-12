Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078401;
	b=RaySn56L9YwFiyOA6w9eDnyO5K4u/oeAqJnOulk1NqqXIP9c6Z8DD438V4Nx/0oGnjIX
	 WgQ7zRU1mfU7A2PoASh/sQW1KW14Vkb33oaNB5OqGwCxp+nsJ+O34Glhrrtuwo0qi9xY/
	 HdKZWc18EIwd5RO0qceliSaGkGiITwjhS9+S/TBsq8WCuWtt4l1At68Xb6+ngdx7E3Clv
	 hVGQzqTUDNhO4IjikRK2TH/ZpzG203hKe+S1yDIXk+z0gSFen/FQwYbQb8kWhgT+kOoRd
	 xwWnSn3qSdpH3/GIXsKgnD19IpetBlIlPbH5Yd8QxhEkPQcr/gabkQU8drixImrsIfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
	b=d7d9OeCbq6W9cp/QnG+zZ5UQglNhkU5NlidGs4vJM4SgEGOfDcqKE8d+k1rema2SQn77
	 P/yh/pzfub5giyOHWL6rRUJcOHNCQo3b/YlJcsja1cdFnueBEgqK57UzFOIZzPgbq1oAq
	 4Z+4pnL9g2g8mSsnb1T1J/kKWZ9x7QdMUFg0hAv6rA7RiSmwqUycSb0jmI9NrooQvtBkp
	 nbUO4fSX+AocON9Cd4XWT4ajIWLFccg/Ub28ssT8nV4hVA750USamXDFldmLGvAw6HFSm
	 WWWjp2doXSKhGoA2OQriF6rWUW22WMKGepW1v6Cw7vl0HlJqoO5VS4ixAD3fkDMx5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ak8i6pbb;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D198C606A325
	for <sophgo@lists.linux.dev>; Sat, 12 Dec 2026 12:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D198C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ak8i6pbb
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1156701a91.2
        for <sophgo@lists.linux.dev>; Sat, 12 Dec 2026 04:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078400; x=1797683200; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=Ak8i6pbbpBFor71jwef86WN+tHAS7VPBUB0lqgWFqsfcYiuYeberCMSaS5y/lvXrFx
         8kb5ahZA1GMlAab2QPz+KNwyAl+/Z+4FdDh7Hs3YD82mK+1dXrVno//CNseehNhLiPkM
         n7L9ytszAE0Xe7PyA4Kr6RdnAMz1w69iVHBipDV8aqqoXPOSYWeSQ6qFi24si9s6QOHU
         FryGaWXmleHtQnj1MjIc7LW7HZvAJUBbs1xoM+W11+nARraKMpgGsZcpRJt4ryYzn74e
         VsE13oOHiPsqHbAE+iq/rnkVC1Q0GpuYNsn09IOKO9YjVpYWbnJavcPtrurijnPnDPLH
         AYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078400; x=1797683200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=nFqBXliaAk3YVhKzScE6oVLbeD9x/EVDPQRfQOFc3iftkR24HwUiA+C7gzuFxEKKcL
         xXwO+ic2CbITjEj7tj6HRDuTnXbhMV4JLLMT/1lADiOY8pcWAJT3yGV3QMl77vW4aMSE
         B71qEp/dxXMIqBXH4D0NrXZPYeTZ+j1HRmpTylUs3XsSkCfzPmKZfeK3cB/Xf38cDw19
         uMb5oKa473wcxDbmkKTuiBw+5bCzj2kVmWLifY8nNxH2sXDcFKTBVYghuCigrQRfyd9S
         ArZXrcuv0Aa0YpKNe+Wv035YY5PXomx/8IBeKa54wI29R/X6ZSv3eEMBlnx1G3CTEWGH
         sNbA==
X-Forwarded-Encrypted: i=1; AL+hErE0hBJiyBG0EswGvaeyiCPZ8wKAhIsMGu9C0Q+6UAQOohZVYXyeQ9ZOTSmMlNqodVVquz5+Eq8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPgcFoNh9OEP/FhYxhHa/Pmcy0NJ7pQOT05TIYlVii9gA3tgt6
	68AShNx46bXMwTi89L7dBBajCI4zpJZJ+vdx1ut7JeAVOtE4XQXWFYgT
X-Gm-Gg: AZFdTZcXe3JQU0lTM9eH9epPX5EI4VwAWzWdYcFTg2Cu0v61nSh/DZsu10o6mnBQVq8
	iIHgpYGM3o2+JEj+rs7jPRKV/OvLJ2/9EieUdf8SjUaQgRDjueGd2WrTmINdDOXUEyi776XAmuF
	KcyGup5bAw6593HJ3fHt3oo4RCTPowKRG8BuEwLyNIqDf0vC7gkVtKkGWYk1N8WFqD9OMZ+f/C3
	nOW0VGQjsrOibyseScw32vhDDvqp5JY3EUB7uO9uYelWBFK+gCAZMTzOQUP/qIU7+7H5dxCCB+l
	PH6w0FDGL4TCRkYt8JhmO54lzZ5a59do7YbtOqG8aQg5b/2WFNlPZkuwzaVNqv7wsGIFnRjPj7T
	X8cZsdnmyBhYggl6MyP6Jn4kvdC+hG0dUPFtLgxYoyx07w7MN6lHIzAzOA6SECZjYIdurwamHu7
	vsgAagOEPUPmWy2MgBtKpaYh8/EYAiu9ppKHq1Z++DbavWn58fIaHQIwcOn2fdC3rKKE+ip59tY
	3xd/Bf/Lf2hLyFU4yPA+8ncA7SDi6yOB9Q7zFc7zmzid3SXqTYGV9kTvsYrQYF26lKaOiDrdU2X
	OqCqoG2dAvA95GrObr/wKUriP0g+MZQY+niRDI3q7tYp1OUV
X-Received: by 2002:a17:90b:2f4e:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b8ea03201amr455897a91.65.1797078400134;
        Sat, 12 Dec 2026 04:26:40 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm5351647a91.1.2026.12.12.04.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:26:39 -0800 (PST)
Date: Sat, 12 Dec 2026 20:26:23 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, 
	"GUO Ren (XuanTie)" <guoren@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
	Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	sophgo@lists.linux.dev, Alexandre Ghiti <alexghiti@rivosinc.com>, 
	Leonardo Bras <leobras@redhat.com>, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, 
	Xiaoguang Xing <xiaoguang.xing@sophgo.com>
Subject: Re: [PATCH v8] riscv: errata: Add C-SKY ERRATA WRITE_ONCE fixup
Message-ID: <ax080dxTYlvCgB95@inochi.infowork>
References: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>
X-Mailing-List: sophgo@lists.linux.dev
List-Id: <sophgo.lists.linux.dev>
List-Post: <mailto:sophgo@lists.linux.dev>
List-Help: <mailto:sophgo+help@lists.linux.dev>
List-Subscribe: <mailto:sophgo+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sophgo+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sophgo+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>

On Mon, Nov 30, 2026 at 01:58:35AM +0000, GUO Ren (XuanTie) wrote:
> The early version of C-SKY C910 core has a store merge buffer
> delay problem. The store merge buffer could improve the store queue
> performance by merging multi-store requests, but when there are not
> continued store requests, the prior single store request would be
> waiting in the store queue for a long time. That would cause
> significant problems for communication between multi-cores. This
> problem was found on sg2042 platform with the qspinlock lock torture
> test.
> 
> So appending a fence w.o could immediately flush the store merge
> buffer and let other cores see the write result.
> 
> This will apply the WRITE_ONCE errata to handle the non-standard
> behavior via appending a fence w.o instruction for WRITE_ONCE().
> 
> This problem is only observed on the sg2042 hardware platform: it
> takes hours of locktorture stress testing to trigger the livelock
> once, and an interrupt can break the livelock. No user space
> application has been observed to hit this problem, so there is no
> need to modify user space WRITE_ONCE(). The vDSO code runs in user
> space context as well, so its WRITE_ONCE() does not need the errata
> fence either.
> 
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Alexandre Ghiti <alexghiti@rivosinc.com>
> Reviewed-by: Leonardo Bras <leobras@redhat.com>
> Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
> Tested-by: Han Gao <gaohan@iscas.ac.cn>
> Tested-by: Yao Zi <me@ziyao.cc>
> Cc: Chen Wang <unicorn_wang@outlook.com>
> Cc: Xiaoguang Xing <xiaoguang.xing@sophgo.com>
> Cc: Paul Walmsley <pjw@kernel.org>
> Cc: Drew Fustini <fustini@kernel.org>
> Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> Reviewed-by: Drew Fustini <fustini@kernel.org>
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>

Hi Paul,

Gentle ping, is this patch OK for the next rc?

Regards
Inochi
