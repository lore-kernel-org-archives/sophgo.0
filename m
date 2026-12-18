Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618269;
	b=lky+jz/WvA7fl8LVFlmJQjbC6zgvkfiCIEPLgawPEYSXz3Ak9hkV2PQvjHPYDycW7rOM
	 VTLPiLjOiCI+kivLMMwGKgKFbBDmhzWTTkDvmv/0Ea0azP/itrcJZKwcFO4wey1zQjHxO
	 qIqXKn884f/gFK7U48yECZwf9ybMyOsifUz7KLykQpNBYWjpkR88x4Utk/7x4sS0syGMQ
	 Yjogz0g50gzm0olsH7AtVcqAeOHHDVtuFcB97tZ1KQ9dIXh7L5nS51rzhEmCmGqkZGAHl
	 UzFmBtWF/mrbKQz9Zr/tXaJH9Et+Gzo8NDNVH6zvdv3DyevQ3c/oA8AB9/+Bw7fYDcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
	b=HKfK4dd3/JYZ+B59zQN72JQ6ma1D5vVsGj0C6H/Q4QPvdPPjOq+rn8EuTw5qkKlWCaVT
	 LL9qiySsSihlZ6wH3mMpLanSmqO4B6qwVCzCCCtff8ShpCTsfcJ4HD4dj4Z1+zCCdEAyP
	 vnSRsJgDgpgIsH6emwJq+CpUH+7mA0r/oNVvmWltBOU6A4xAqDLMo6Y5TjwjA3tobHS4J
	 FhU/E9HVj98VG7hnMnXVauq+26A+AdE3p5lK57wCrSd2MMQ4M/VyHkOZ/fm1K2zUrW4lR
	 hwSLAWcGHqgnjkXAeesLd+svH40uKagV4LczMNHJPDtnWPqfSHLrDgcWcn7s54dshTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b="ZFKuP/vg";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF44B606A680
	for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF44B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=ZFKuP/vg
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19503055e9.0
        for <sophgo@lists.linux.dev>; Fri, 18 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618267; x=1798223067; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
        b=ZFKuP/vgDEdCYOPl5A6wopY+5A3oiUluKlTugIB/8+rX+83rBRpqOvrEPT8k9v1KqB
         aFEMOBMzA0HaQ0S+OJPqxZJEd+c/Y4p/mTtE/XCVJZTt06uvNTQeTb4N2IKGxwo6c7YI
         TYA50QpYA3ibMBVdO5A+7fL8joPen/y1OEDAs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618267; x=1798223067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
        b=r5AbaC2u0OHlw4b9oCRI/U0hb58xVXoIZUc+jW5eP185N2sRZbi7IA416Ax2mXhSyl
         zXHGn4PvrDn9ZArD4ff48mODe6szmB47tfvYPxepm+ceJV7upM+iX+eIUZwADjuBRudy
         aA0ioo3NKB7JOY25ryiErFpKTSaAozb0btPlCdceIKky9ZYqNFFStiRaqnfdhsFr3o7P
         bURhuVN/o31uKiA/fdB1fCw+v8rAy+Ny5xusv8Mv/e0W4r5gXAjtaxjPtddnMnbv2/o8
         kiSW6tZevO0uYtgaQy/Ue2z/3JLAUl6WA30OlakwzuF8++QPZXJtM0rhB2TxShGsFqZS
         846A==
X-Forwarded-Encrypted: i=1; AL+hErEuiY2sLUmWNl2y5VipzV/2VfIYFP00mvxNEvl3l+kipNEh2b8ojRBK+dBRNHY2Gsmcrxl3zE0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEW4JWg6QJp2pTRURMZ2crev0wFrGM4IICZWpu1DdC3nEjrMWa0
	EhY/bfv6tTpq4ViU+1Q4FVFjNKd9Pgapw6StzMM9N52kReGOJ9HKEuGtatF3B1/ufdU=
X-Gm-Gg: AZFdTZfbKszL6M++JFIuAQKrXbFhCDCZSGuLfA2FSv+nIEqv9hXTZgWnvrXqEluVXe3
	/H70DzlVHbf8XTzpsSlst3hhN+8cYxNpll9X6vS+bd6bbOjix86DZGcMRgGommDJeiyBi8jZq8O
	DsJtNH9VYfdA5ctVmuhipT49upyo52X1uD84smkQSuKOQREuEidiaLqRwF4Katywrgt8VxwXvgi
	jZoVf07GWgyLSUNfM8sp1Ul/S5qRGYalSlq1uGYLCbxis/QZHvuKS2h+JKKbIUmtpzkNwte3HiU
	0ZcvRqady/md3VqkdnIu6EKZAGvUzFHs7PEn0UC3KZZ2MVSEnUcgxGvlW9x3hEhTxg9CO/MaGwg
	4Nl78eTyWUJ/eRyJhC/PA3v0yJTMtuMBxWhbuNw8pf0eqY/mIAhTVQeviioVQ9jrHD8ZN8i2kVL
	31AfG88JU1RZHe6+yhZvfzyWDQgt2OVIVBslmCZIxR41XAymSN/R0xGPDjPVB/+MTUybFWYN0Tw
	2mpJ4RHXI6FUJWdxHL3Sw+nSZhl37DxzVnvJL/ufjHn6m+sHb4WBQ3HcUrCc4Jvqjbk7PGxyFhe
	6Aj5sjnIFcl+g1EjAT8Ag1wY2jtYB82eBFAXTdJ0rguT+Pu0FDh/JZrluxNy00fo1gPS+2Vjrgi
	F0sy3QxUf+2wAyuC+ZN4GnZO4YhEuuo+0Fumjwla9eHL3OR6cQrItiUacz14wmQrT7sAdemMWFB
	8Dw84kiWx+ai+kIbWMZq+PeqH6nqCnNgQvAsl+4epg9DY=
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd9e0cea12mr116925475e9.20.1797618267376;
        Fri, 18 Dec 2026 10:24:27 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:26 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 2/5] usb: dwc2: gadget: skip per-frame completion on EPDISBLD for DDMA isoc OUT
Date: Fri, 18 Dec 2026 20:24:18 +0200
Message-ID: <20261218182422.49650-3-vadim@yuzi.co>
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

When the core meets a descriptor that is not ready (BNA), it disables an
isochronous OUT endpoint and can raise EPDISBLD for it. The
endpoint-disabled handler then completes the requests at the head of the
queue with -ENODATA, one per frame, and advances target_frame.

That loop belongs to buffer DMA mode. In descriptor DMA mode the queued
requests are in the descriptor chain, and the OUT token handler,
dwc2_gadget_handle_out_token_ep_disabled(), takes a target_frame other
than TARGET_FRAME_INITIAL to mean that a chain runs. After the loop it
no longer starts the endpoint, which stays disabled, and requests queued
later go into a chain that never runs again.

Return early for a descriptor DMA isochronous OUT endpoint.

Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 2f71a7a24419..4440dc4542f6 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2905,6 +2905,16 @@ static void dwc2_gadget_handle_ep_disabled(struct dwc2_hsotg_ep *hs_ep)
 	if (!hs_ep->isochronous)
 		return;
 
+	/*
+	 * In descriptor DMA the requests of an OUT endpoint are in the
+	 * descriptor chain, not one per frame: completing them here would
+	 * take requests the chain holds and move target_frame off
+	 * TARGET_FRAME_INITIAL, after which the OUT token handler never
+	 * starts the endpoint again.
+	 */
+	if (using_desc_dma(hsotg) && !dir_in)
+		return;
+
 	if (list_empty(&hs_ep->queue)) {
 		dev_dbg(hsotg->dev, "%s: complete_ep 0x%p, ep->queue empty!\n",
 			__func__, hs_ep);
-- 
2.56.1.windows.1

