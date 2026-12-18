Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618270;
	b=oKzEBvLeztlbcVX7sGHLgmnVJ+zOlGeFbHVMNr86Q6PJdG/9biOsTF94VdRBlPYPT1Mt
	 HpcVWuuApGPjj6CYl8NtmmhT4NhHcdTtlVqCMMnG6IGWzoMB9HSnSjnTTAHSif4Ks9IlK
	 IgLwUMv5rdXkrMvm+KeAkUZd0J+chV9IikLx7UhByRhId+J0GAfhr1ZYmrJavZ9TWH1p/
	 yHLLb4xtt5B8MXcDZBaKukkMf92Vr1P+az6UChWxiFDmYyGMc+IagjgskIGanvBi2tZHJ
	 Ukp38DeUvvGLLXddJi5vy1zBLR/s0iiOH/Qk+vzVYlPPy927ypDGo6PoK97ERwW42yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
	b=HRBeGVmLo4LUE3dpNdu6Un1ciNuCOju5DplZAoM7wiz0C/9uOT70lv8+JRUyRKAoM/WP
	 HeVFL/nyT8dHzzmD40YJrvz8tsfJhXI2RMS394IwhMNqv8sGzwavEDgfd0DSb2jmUpnAL
	 u1SSS6xLJ2WZf/kYDd+ggPbSFNYzT8YZ1DWVBDxWz9mhq0wvEsgccTpiFJPCWlpDxLqg3
	 gHSCuDzRD4qK5mNnARfeiRppAT6WVkG7KR6t61l7S2pbDrpSF64lBfdxmZxlkPX5B+vmC
	 NQbGDgNuS/IqHdIPiIgBQQ/jjUxlFPwAga4y+TfgyNEGc1/Zlxz9R/YVVh6qSlwh7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=W8QvBRuO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0611B606A693
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 18:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0611B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=W8QvBRuO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so19684295e9.2
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 10:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618268; x=1798223068; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
        b=W8QvBRuOvfqbXPcv+dXYd3nOtNnW325fXOKRrY9PuKIP934MZbQhJGzCiZChHf9Wyx
         FyTZo4ehdLVS+8fz1s8wUfDKHAgoVrK/Jqx828Cq3N6D9IzKFaC0luJJSJjKOWzaHMaa
         Jv4ruk3V8kTBjDC9HQCfhh6DLyuKqetbIB41M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618268; x=1798223068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
        b=HjdtccXh4KacAc01rKDmy+TlWtnBoTUgX8QSzw8dTrRx9TCOMvuki2j1bvndyQzV+m
         JVfKTl/mTLyyRijAwdo8WMA2LjU9hNTx2b4xH6WYFxDroSJwXbKom4/3ZUwcNlm+Z6pO
         FhH2IIxBLInIPVYpi/IeC5utvMm53U068znji2HaT4r+LSmhELqYAftuobKxbqR8YnAN
         GgMUJSm9YLGqPMBZYq6msLTNrcHT4zdGgmeqotkMpQLpoJLYVOWJ8S1+4nHSDsl2Z/Nh
         QT9QgnXsGj2Pv9fbxKziVoH1BwfOlR0/c6T5I9MIjeP7UZ9wWiIwdyu4Nt41aS501/HW
         ll/Q==
X-Forwarded-Encrypted: i=1; AL+hErFcLjpeAPYWjgwJuDNCWhmpeCZCBxZ+SwPPq6wRExbwNkA87jtEXuRrEMUU1hyMl64uIt/t/ek=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIRJbMViBKOOIxLbFaMq8i75pZnWtbcCYhw+ibOCtDjs54ygRm
	MFWzIM4eq0Fo07urgPJlpp89lgyXQeaoXk3AqWdXzFOOihnPCQTYOs53Sss/kvQNCwI=
X-Gm-Gg: AZFdTZcbGgTmOIRp82IzQDWW2AIf7uccm1PvEQ04ii/mgQJdu0X2vfL2P3MAjl6JP8J
	5Wu9lM4prpQF4ghzF95WE0alu9YhlD1lZXjUx7W1CpwUcf4OnEVZOfRmcSsVJwmGJ+Uf7Ik4qop
	oZb5sSjV1Srr0YrfoKIvWWtuGaYrOX35FQ9lKHARTCLfONZi/8MEK8EblpgVAiT/sRF8u5F40SB
	gmSX7zjhbdfw9GXWI7ezhQQkQ4SO+UBzVpAKK7QA8+HbIAcrUgCEF8ZJ+j8kFFy608kvBiht8hf
	W4AATKcBTOnG9v27VExyrKpIN2pXpqiTw6xTImtAbQtPzVcg77oqylmoMsjBJ3XdBvbJbVF3nUN
	xIh5E4C2+DNHu1R8TPXX4Ch7mbrpuGuolkt9mhyQe0K4byt+tpn/yATIDj6hXv8Tux5LRbq8peg
	INiUwYBxO9CirOKZ0ugCkgyOQDJuYpPbuh8XaJ79AbNE97QgXnpeUH7gD5OkDjX0OM8QuhwUI7i
	96kLP2KsRwRYH1A+EHPwC9RapM51iqzz6uPrci5Nee3P+XT5Tx02aBq5p9J9ZsfKee7vIMAQ6gM
	yXJImCVTJ92oM4R8U+Jg1Tc2gEX/uxLa8I6u0EXERHDHiRQE632tQqQpOgFoEmb45BCIPrR6HzX
	Yx7W7ASu3/Jm9W/Pdpwi7BDNlIjq0/Gd7PWSGQGgNnBjKU5ocXx1XB7l30TrR1mMSDN4bXU+53n
	UpoCe/ROCHvzTHEJbNH/1xM0eiSOgvHFVbsg0fyoOstQs=
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr123800525e9.9.1797618268528;
        Fri, 18 Dec 2026 10:24:28 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:28 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 3/5] usb: dwc2: gadget: mark completed isoc OUT descriptors host busy
Date: Fri, 18 Dec 2026 20:24:19 +0200
Message-ID: <20261218182422.49650-4-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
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

dwc2_gadget_complete_isoc_request_ddma() walks the ring from
compl_desc while descriptors read DMA done, and leaves them that way.
A descriptor is written again only when a request is queued into it, so
after a lap of the ring the loop can reach a descriptor still marked
done from the previous lap. Today that happens when the queue has run
empty, and the loop stops with "ISOC EP queue empty". Once a request
can be queued while the chain is stopped, as the next patch does for a
BNA restart, the loop would give that request back with the status of
an old packet.

Mark an OUT descriptor host busy before its request is given back.
Isochronous IN is left as it is.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 4440dc4542f6..970e98e0865d 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2253,6 +2253,16 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 				DEV_DMA_ISOC_FRNUM_SHIFT;
 		}
 
+		/*
+		 * Left as DMA done, an OUT descriptor would be taken for a
+		 * completion once more when the loop reaches it on the next
+		 * lap of the ring before it is filled again.
+		 */
+		if (!hs_ep->dir_in)
+			WRITE_ONCE(hs_ep->desc_list[hs_ep->compl_desc].status,
+				   DEV_DMA_BUFF_STS_HBUSY <<
+				   DEV_DMA_BUFF_STS_SHIFT);
+
 		dwc2_hsotg_complete_request(hsotg, hs_ep, hs_req, 0);
 
 		hs_ep->compl_desc++;
-- 
2.56.1.windows.1

