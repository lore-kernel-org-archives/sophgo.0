Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475774;
	b=1KBt7rqp/MyjIMjhyeoRNHyeduy+i3Xe6Ebw96ebOovh/Te0T202S1avKrv5Tyy9/iQ+
	 PnRxgYg9phz7NDke0R1M4CkztUzUM1Buq4J9EfOb69FGywTmzH+2inGJO0lDoeJVOYiQw
	 53ORMT7xPVu8vI9W2mCUPBNQ92Tf1css5d62rmQvTj5sBOfmNRtHXYNZvRNSxqNUrDm6a
	 8NA+uWVE/BfINP7C82USV3yAPu2Gs2tWvjuZr8Xq+02/KgCjG5HEO07bSriTX52GAIp9x
	 6NONBrV4xmcCWIJgFnppKQ5p43tPxMjCJsP0cw6rtEc9io8HUDMlOgPjkWscXPXJGtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
	b=eWt/B9hA1S9kwXOUf872LkxGbwF7XXotK97se90C4r8wRX+njIjiimGKPc9sqBDU10q6
	 GGCaiqpw2TiKIMXtlXyozZ7Zd6Zx2M9LGOM8WnCXbCqTVBfJIpAjiM0/0Tkz5qoer8zkE
	 IJnIatTIZNtTSeJTt3I0ynrSZpsHOTtw1PpbB8oLCrDTCqNIGbKbpYtPZizNiOP1mJ+ji
	 SnBHqcZCSQ4DzgCAKCinBRfMb8q/NSlH8ER/JhzoKXGYvNptCSt9TjhTmOgrs2Uq8cyZe
	 QMBJGt7jC+lXPX3cUydANghi1tqzWQb7ahpYBwL3tFpI/kk/kjFTMoCvJ2qDEOVHg0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=g7sW3v8F;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB73606A330
	for <sophgo@lists.linux.dev>; Sat,  5 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB73606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=g7sW3v8F
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso1696746f8f.2
        for <sophgo@lists.linux.dev>; Sat, 05 Dec 2026 05:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796475772; x=1797080572; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
        b=g7sW3v8FL0zyWQhN6wbkvBb9jA/g66qg4tdcnEFBNlc+G3JuaBpyXuTZWIKiQPcpNp
         rbW9ePX1CxTG7D7LT0d4cmymAJxMkokGTgd8jbcCnwUtIwEwlr178sFra92RkWkQIvPL
         5mQJk9Ri6Hlpv8Fo1GdI2Yji2N03z+VufVM1w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475772; x=1797080572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
        b=lpdcR4vAzuE8V6wTJ/xzqEO8hwNERTVKaMZmcf55LAVGP6X3D/srhaK/RA3eu2fc2s
         UYBexVckopyloWmok+uJdLQHX7JbF0vqkegWUUaqcZ0IRV5QlfKi73Q5EVj6IqIDEwi3
         9SDiwbbaHNq1cPbF8+rMLNsj/Xqe5Dq8Ty8xU+PIGmncWtrVWmRM7Mc9F6q/wmE4NvNc
         BRmtfti84weY/6/gI93fT57QdfaQN4kJDwkZm9B6UolPPYiq9AHjpLkdauO7T5k0usCJ
         awSn3c6Mo+ytM9M+BiErwd14gOHc3iKU3hGksPMDvXEBfbEG9iDHsBrRkdNghYAcpGlu
         +Y1A==
X-Forwarded-Encrypted: i=1; AL+hErHTqt8MJ2qzJBI63Ubj5YHmLGE/6CvCYvWuPKIo5eWLVTYwPqFSLCawHNpeKj7I8J7vmdyo9l4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEROSaDUsOwo1S6aAUnpC7nuMBVA/96pHFAmVPO1Fm9+oqIZyxV
	bUwbCVskYIdpkgyJ0F4RZBKlnb6sWv/Iu7B5JJSEtq0vb7lyKYPtGANkDZmknQALSbs=
X-Gm-Gg: AZFdTZe0bGXLispoinlv8wNtfX62ef43IRe/QhNbzj96Mn+Kxdd6Bjq9/3RqMhYfL61
	kD8xr1QNPgltoMaXuaQVLpxCVTHYwR6yfORX8cMXGlDb1fg1tkC8Je2pWp+LyQ/9n277hZDx2jx
	17ZYhBylAO9LKA3iu9cel9mJr01q1dqJxXYp6/29DP+twGcxg52QWB76joG//eYAGOFr9BYGI8I
	0dT4W5isMQbLCV1/fsW+WJWL5Mz6cXYz5oi0gVxAqgTjVnTj3uX+6SmErMa5RIx3XyOosO3EBbC
	7VCSpSoevYz+t7tGxozR5w9zWxmwc/WXkaCu22IcPQXsGEUB2HsoEzWO0mLCmyfxclXF97KFgzl
	1ZixdVdmVjW01EfKCil0sQOutLnm/Kp13qQNoPPwozspScpB/Ye0tFfET5L5JiIXZws4dIcwqb1
	H/sO717HVet+W2K+awjpZ0U70Q0Xn1cFXm2+RlOgaH4+ldu4p1SrwkVEz8HUYy60/cIqr1+PKgo
	P8q74x8ZIbZpxbxpTvx+wX5+1ekfyU7hczy339GTWuKOavvPeQ8Pj5OkD/rXemQ6nuR6r/uHA9B
	vrgRg9Eocs6zdwGi9MuRWH10PM3EUBsGxKtdzlFaMadDhEIQzdR2Q3ggg95iDW8SNSaOK6IN25u
	3eqtFNjwB48Ii6OQyUTbcetqWHS2nhlkxwsGPGvtvAdCediLgWdXTXt/icolg5X5GBMzV75k2kN
	pTEIxtilrds77Lwxwng6KCog==
X-Received: by 2002:a05:6000:240f:b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4d1ead4f8b9mr11015173f8f.38.1796475772334;
        Sat, 05 Dec 2026 05:02:52 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm10907139f8f.49.2026.12.05.05.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:02:51 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: sashiko-bot@kernel.org
Cc: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: Re: [PATCH v3 1/3] usb: dwc2: gadget: restart descriptor DMA isochronous OUT endpoints after BNA
Date: Sat,  5 Dec 2026 15:02:50 +0200
Message-ID: <20261205130250.341855-1-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <sashiko-outbox-243551@kernel.org>
References: <20261201142920.49830-1-vadim@yuzi.co> <20261201142920.49830-2-vadim@yuzi.co> <sashiko-outbox-243551@kernel.org>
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

On Tue, Dec 01, 2026 at 03:04:39PM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc2: premature DAINTMSK unmasking in
>   dwc2_gadget_restart_isoc_out_ddma()
> - [Medium] usb: dwc2: synchronous request completion inside
>   dwc2_hsotg_ep_queue()

Both are right, and they have the same cause: the restart of a stopped
endpoint ran from dwc2_hsotg_ep_queue(). In v4 the queue call only
unmasks the endpoint. The core raises BNA again for the packet it
holds, or OUTTKNEPDIS for the next OUT token when it holds none, and
that handler restarts the endpoint in interrupt context. So no request
completes inside usb_ep_queue(), and the endpoint is never unmasked
while a giveback has the lock dropped outside the interrupt handler.

> - [High] usb: dwc2: infinite completion loop on stale DMADONE
>   descriptors after BNA

Also right. It needs the BNA without the XferCompl of the descriptor
before it, since XferCompl is handled first and refills the slot, which
is why it never showed on the board. v4 marks a descriptor host busy
again when its request is given back, so the loop stops at the first
descriptor the core has not written since.

> - [Medium] usb: dwc2: race with dwc2_hsotg_ep_disable() when dropping
>   lock on BNA giveback

Right as well. v4 has dwc2_hsotg_ep_disable() and
dwc2_hsotg_disconnect() bump a count in the endpoint, and every path
that dropped the lock for a giveback checks it afterwards and stops if
the endpoint was disabled meanwhile. A USBACTEP check, which I had
first, would miss an endpoint disabled and enabled again while the lock
was dropped.

On the SG2002, with a UAC1 stream from the host and a test hook that
holds back the function's requests: 100 rounds of starving the
endpoint, with 250 stops and 250 restarts, all from the interrupt
handler, and 200 interrupt holds of 3 to 40 ms with 304 restarts.
Capture went on after each, with no interrupt storm and no port reset.

Testing v4 also showed that an endpoint stopped with nothing queued
kept the held packet, and the packets that followed, at the head of
the shared Rx FIFO, so EP0 and bulk OUT stalled until a request came.
v4 NAKs the stopped endpoint and drops what it holds into a scratch
buffer, also when the endpoint is disabled. The details are in the v4
cover letter:

  https://lore.kernel.org/r/20261205130225.341741-1-vadim@yuzi.co

Vadim
