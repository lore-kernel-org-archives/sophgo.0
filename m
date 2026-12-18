Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618269;
	b=L/NriOBmwE7pRFDVBlB6m65LDVXJzxb7thl7kyiOtAZdAS/0FRjh9bnpnv9E3rZjYc8T
	 HR8kxnGCMY88kCp/eU5SRMpu/OwheTYghDvS689QCjM5s9A9A63uVKDCsxrRpc5N9c+Op
	 iu6eQnosGd16J/VftlEmqUOeq7kGUIwza0zZ50z/7fSFk27Phsxv/dVTsJS9/24fiPSwO
	 LORtpIA4YvL1ko2NH2lINgUPoy7poem0A9j/Vu7x9hbj3XLg2ZlxE9AufwhFz8en2fMKy
	 +Xhf31kBN5Q2YqLGt1b+Tnbk9dBiYGwSOSvTA89OpTHC+d0y4vmenqVIAVzbY9sfBqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
	b=WTTEsAMZteCXdpU4Z2mlSQEnvsaQbHRjV3PksryEJyU9vJ6anQmcaU1OchYDT8ZJ1G+E
	 2sdmc56HyoSOh+H8PJ7I2At1jmAB3Z5g2Y8hJ2MRCm9iSJBMGZSoaYoVyZLBwkYrh5wt0
	 8JAf4Gy4+mGIWcUh+zXd/h/GqP/DEMbUDzwn/UEA6eksv4xbZPSdsXyMzw0sVk697r3EJ
	 jOGJKdBG6MvzwifymIg+y9xa4O6bKpBufpnYWlxsizoMlrU/2UHuVjdxlvxouLsA46ROY
	 pflOGFGgn769VzyPyt2rjyWvxeQfLIEJZsI45cA+JpP3DXUNF2Lptqv5DneMpwakq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=hU7TzLBT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5EE606A339
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5EE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=hU7TzLBT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so16248865e9.0
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618267; x=1798223067; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
        b=hU7TzLBTdsRUrBBDo5ZoWA6tRzx0Kg917aOku/rCIdaPt1QxTm0orAZOSWRMogeD7L
         NEXWW8+w2mONOgIMD12UBf5WLI5MHOa3soK5GUBEn7ieE4Gxf+UQ28/KDOKr0onF/GPv
         wdTMzFN5p64fqCxaV8XjvFlRvyNM1OPzWwKU4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618267; x=1798223067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
        b=qU0F6Sse6hfm0VAjYx9jH3xreCAiVcLmWDzufMytbpASwwrw6Xu17HNTem6PwMnG18
         PEDiXdGgJvhHVZGceeDnYet5PtOgLrXw2mh7E72RSDsCpvS2nt4lNbDrTFcs6ZoHOsfT
         co4lKjI3m7xL9osSXulncjhant7FIOYqzsroQXHtzOKs7sbTX99UxDQN/TIHcKknNfpt
         qsy5Wxs6606eDodBDc4PxTXb4m6SQxknPqo2/Jgcoia11XVrplei2TmTX29+CSVR2nuh
         3GjuJkPbSz0ppcqQcMGWHYthBv/4pnKrmsauJl1I0hxNSkpDvNr01cukavRIwh/eRlEN
         1jDA==
X-Forwarded-Encrypted: i=1; AL+hErGRdi4ebJQxVYwmb4Y9wbk8Oc/0Nh61ZpFwLgbMj/Gsq9xi7GjizQBM7jmGBfbtJVfgZd6dBGE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFGJnR4dUGf7/Gy3QAqXFDci6adfeJBgaWK0feW5dmi84Au6fsm
	Ln1CP9ESJIjrmikK3jMq58mcOSH2zIjJWuycGZw7kfcqyQvrBugofv8iYC4xspXhq14=
X-Gm-Gg: AZFdTZfLBDIUfca+F/lub337idfLqQfqZ08xvC4CgtEazZSFCzdfI+daaaYbt17WwrI
	6B0HYZqrUMQ0yPDGnQyLOWdrP/XWGbas2Oz1medk+rFK3GFM2MfCRKdVQ8mL6VeefFI2148eI/O
	E2/RARO9due3+gy8K83CW2QqCtRj1tXAtv4iwDBGvNDsKckJolj+YSYOOO4npsHQylyRde89hjX
	A75iwhP9dXjqU0/POI/ZDPzD0xpEv5s3k9YXqcGgfH73Pf1OhpRQNEeJsNzAgGehMe5OywIGf66
	Ex5CW41s99L0BKlpejxZBrKZHEwwMJVJpAwNdku//VcZzc7LfqBnzswRuJKfgxtmfIzeJDqKhDE
	LUQLjfWzT8MCrt2rR24TZ0V0gfblDwW3OkBnLEYnRGHVwfViKYTZZa9YHNd8S2tvmrgcksbctGH
	Bfj5n2K1zliUlo/XWEcr+dhboXKLFzjPgBOd2A1m/Uu/dXXJdoyaDZEgBmyLI4PtFiMKK9tWmVU
	mK2yl59tD+WtWubCGInMf0O92f/xp0n+f1MVOvG55tuC30A5psjg5NwtIEC5ePCVyjh14j4k+L8
	swaBbQ+3UQul9dnzeofn665WEjouSQTUIzV0+M5+RxH+x+/mSVtFblud/OSTnUgjRoaKZgTIRCW
	fC+7yaUAV9P5ijffE0VxbDN2hRNOumtULa0LAHmkXEsoSygHWFWpjxZdfzXvaNtAloJSfn0gEit
	56APR/o+xkEg9dyPxySEVfju2i0rqC4VyViotFMxCFWeo=
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr106383885e9.18.1797618266231;
        Fri, 18 Dec 2026 10:24:26 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:25 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 1/5] usb: dwc2: gadget: write isochronous descriptor status in one store
Date: Fri, 18 Dec 2026 20:24:17 +0200
Message-ID: <20261218182422.49650-2-vadim@yuzi.co>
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

dwc2_gadget_fill_isoc_desc() builds the status word of a descriptor in
place, starting from 0. Buffer status 0 is "host ready", so until the
last step the descriptor reads host ready with a partial length and
flags. The core can read a descriptor of a running chain at any time,
and after a BNA it keeps polling descriptor 0 of an OUT endpoint.

Build the status in a local variable and store it once, after the
buffer address, with dma_wmb() in between. Do the same for the host
busy initialisation of the chain in dwc2_gadget_start_isoc_ddma().

Clearing L on the previous descriptor stays a read-modify-write, a race
that predates this series and is left alone here.

No change in behaviour otherwise; this prepares for restarting an
isochronous OUT endpoint after a BNA, later in the series.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 0744dcf33165..2f71a7a24419 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -913,6 +913,7 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 	u32 index;
 	u32 mask = 0;
+	u32 sts;
 	u8 pid = 0;
 
 	dwc2_gadget_get_desc_params(hs_ep, &mask);
@@ -934,29 +935,28 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	dev_dbg(hsotg->dev, "%s: Filling ep %d, dir %s isoc desc # %d\n",
 		__func__, hs_ep->index, hs_ep->dir_in ? "in" : "out", index);
 
-	desc->status = 0;
-	desc->status |= (DEV_DMA_BUFF_STS_HBUSY	<< DEV_DMA_BUFF_STS_SHIFT);
-
 	desc->buf = dma_buff;
-	desc->status |= (DEV_DMA_L | DEV_DMA_IOC |
-			 ((len << DEV_DMA_NBYTES_SHIFT) & mask));
+	sts = DEV_DMA_L | DEV_DMA_IOC | ((len << DEV_DMA_NBYTES_SHIFT) & mask);
 
 	if (hs_ep->dir_in) {
 		if (len)
 			pid = DIV_ROUND_UP(len, hs_ep->ep.maxpacket);
 		else
 			pid = 1;
-		desc->status |= ((pid << DEV_DMA_ISOC_PID_SHIFT) &
-				 DEV_DMA_ISOC_PID_MASK) |
-				((len % hs_ep->ep.maxpacket) ?
-				 DEV_DMA_SHORT : 0) |
-				((hs_ep->target_frame <<
-				  DEV_DMA_ISOC_FRNUM_SHIFT) &
-				 DEV_DMA_ISOC_FRNUM_MASK);
+		sts |= ((pid << DEV_DMA_ISOC_PID_SHIFT) &
+			DEV_DMA_ISOC_PID_MASK) |
+		       ((len % hs_ep->ep.maxpacket) ? DEV_DMA_SHORT : 0) |
+		       ((hs_ep->target_frame << DEV_DMA_ISOC_FRNUM_SHIFT) &
+			DEV_DMA_ISOC_FRNUM_MASK);
 	}
 
-	desc->status &= ~DEV_DMA_BUFF_STS_MASK;
-	desc->status |= (DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT);
+	/*
+	 * Host ready is 0: a status word built up in place reads host ready
+	 * before it is complete, and the core may be reading it.
+	 */
+	sts |= DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT;
+	dma_wmb();
+	WRITE_ONCE(desc->status, sts);
 
 	/* Increment frame number by interval for IN */
 	if (hs_ep->dir_in)
@@ -998,9 +998,8 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	/* Initialize descriptor chain by Host Busy status */
 	for (i = 0; i < MAX_DMA_DESC_NUM_HS_ISOC; i++) {
 		desc = &hs_ep->desc_list[i];
-		desc->status = 0;
-		desc->status |= (DEV_DMA_BUFF_STS_HBUSY
-				    << DEV_DMA_BUFF_STS_SHIFT);
+		WRITE_ONCE(desc->status,
+			   DEV_DMA_BUFF_STS_HBUSY << DEV_DMA_BUFF_STS_SHIFT);
 	}
 
 	hs_ep->next_desc = 0;
-- 
2.56.1.windows.1

