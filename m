Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774239;
	b=H/fpJs9PNfzBfvdaLUKzqyscKF+W3h6HOFBwfmyQbcKbMVw1uNWoMPn+KH3KiYfYuXbD
	 aVrDUdC4k+AJNmAcEB80ThyDSkIhWTEBO1WGEfQbOvf1aoUmiQL/50DBqbMBsQMTUPXv/
	 UsV8XdjqfzedbonrOc4XG46IBnRbHrlRJdbUTd+oSplnerrXa/eYvM+RsYIOPzELMThfy
	 mdk0+2+eguy2/6c+++oGtI4GFKG7wnemCFH3FKYbBBNkDcUfDLpRtI/tx3gZNgx7kxkA5
	 TMD8VPKoBwJUSsLOA6MH9tsmvAJMTJsTDY81OSN7B6ngYXvJlLyx8GmSddGCP13Fdlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
	b=RBHSvItGE/ppwzq1Oehser/K+qvsqRjGSw/GYo2tvFBgnMFEI8BYoBrsOC5i9l5Ixmpf
	 Vimnq5J6ckH1t41Sr34p5ot3Cal4OcYwMJ8K/ttTC41gtA58Hr8g8/FTiX0b4yusPkRTx
	 N/o/OOQIK4nx51JlppDhk30P+ddujFZoxs2cxl9calJ1nsZlKsT3YsPIuhNdQYB1PwIw8
	 kKnfLO0Jw0CzxwGritbVmaxL/ODBjYII/zueQoeNQJZH72d4Iy3GXg8qUamGOsx1rULwd
	 WWiIQSsW6jIfIu0+IpIOHIGCgJlQOkkrMN1VbzSx678PYMeWwrrMtxlxopNgqh2S8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFHi3lG5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ss8xBI2H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC84606A31A
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFHi3lG5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ss8xBI2H
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9slgp2790230
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:43:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=; b=LFHi3lG5BBdi1jK1
	DUGXCmMZgg9lQpqwSLpaD2+rbIqB5tTILWInFitKMfiRGmxTJqf1adYdQ0ze/Zlx
	Mm1enmg8qyzwvkXcfoE2o5Ssoig5UoMB5PI+q3Y4rwRfBkLqHtZ4W1waKsOJ1+6p
	QTAD/K4M3BFGjZnK7kD9XtbWy1/UbnOyg1v6gKbzuA8S/umMsPhQhyAznVSSeWUc
	iD/TBQqqwz9Uu03ovZmgVhrEw2pnVNUZXx045Xjhcyv9xsGWwmqxJQB8rDy2M+sf
	K3lwAAwbQF0vNVE5Dwz2a5OM3VDvuZOpMSs3aomTKLlUO2wnnwZkpX5VnR14JW4w
	CuRZ8A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2t8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:43:57 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8e969980fso10075607b3.0
        for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 05:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774237; x=1798379037; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=Ss8xBI2HtbzAGjul1muzt/Fis9g3VkMHQgIbqvfIlhwM7pAqSQSfEl+tcUVcPnnlrK
         bLRy4yfu0TSnNyJjgAZrlbf3dUtH6Cv30+HK1M2gmnOGQzW3oIEI/wamhKrrrLLEuNCy
         P5Lk6AI2l6FH3tSKmVAkF+QyKSuQKhtLj4zV2lKQQGbaAoQHCSOTuwZ2HTNCmfXYBWPf
         wj/twunRFLVWKs09WpAsSD+NKbQ9ppAFm2Of6ng7lYTxFeqIP8pR4NLhngoFwUILKrLL
         D7XisdaSPv8cyAA30uXfuKAnbTgAQQYURjrDgyCKVibmqhhUZwOOE8O6u7azjuNELIKk
         htdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774237; x=1798379037;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=crp8YGWAGd2QOhC0ys+GjrKFoSEA1S03mOxObGZslmObb1LT4mBptJjQKkSzD3J/mN
         F7N74jZGmwShd3ctLddF6KltB8GQl+SzCLDinO5p3TtkFMsn09FJBjm3y6hbVU8k0/5P
         GeYOZHpdYhTqua9yORtHMcVhBpgGCxN4zid2teEoumkwkXJ8suXsGytb1qzblR09cHtS
         oBQS7LYJ8NWFJ4hV3Kf44Vyt3Yqv9xQT5mJeeRs19zNW9LIdi8M05Hde51XX9muQqbDM
         YnYpKT2ekhvg2FPz4EM9JwrJZWbxjjx8vOM9rqMgw0BYgU3OyvB6Z04CbQlROA1qpZdF
         fdsA==
X-Forwarded-Encrypted: i=1; AL+hErFJuvEQsL2pubD1tm9niydjqADstspdRVj9dpQ7rFpRO1nB9/P6tuiI0OvlqqSD8JMSuT/KM6A=@lists.linux.dev
X-Gm-Message-State: AB4q+uHu+yiV2Ff0RbeTWBWMS5ELoKdP8hOEgOwFI3+Bwl+2iCm6S1JB
	FQ4gsJajMuh2s+RKA8BisTdNUcTQGjENqrnrd/PwxSoQSALdwtf8aSD+MNf4IHNYnVTAu0Eremr
	S8GbcfIq5qdDbjUZVZ4g45fTOu6mclxzM1a+9DAj63ezM4GxD9F2tos+y/6c=
X-Gm-Gg: AZFdTZefTiKcNH5MlmOWaS47Me+6moQlSRINRBNHM58XRRgO9De+FrNWOTaT/RNfHCq
	EIdg0m+DTwYMnMDhAqb7hKnGUQVbNqNcZnJx0awcHNsiRv4q+0uPZyyasxi7eTBWD7vpS8rGdAW
	NBbTlevvsBHmhdTtAYsVEXkQQeDBhqeDQV3HmlK/Bc5/F06OHAUWlIj+4/xLW5xkaEITFf5/eDd
	dnquk6TbTCrq4uCO9exbdnhO8gat4P3OZF9RAGsLzAXpc91R5zNA2gqdA+wMZ1H0S8XNucvc523
	YqMy1W8ttc8f3/sd1edYrTOnkIuASfa//ZcWCV1mVsWAXc0//pPhir8/LUmt3UCqishktbQYuNf
	gVeJQNBo16EUDl4oIrk8eDYBNAmKmZFuYjWBPwOyt5QW0i/L59/qntAavIk3qY9fOzQVXGCyQpD
	cN6t2gH9meCNBmD7pFSclY
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227647b3.38.1797774236344;
        Sun, 20 Dec 2026 05:43:56 -0800 (PST)
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227487b3.38.1797774235645;
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm13940847b3.22.2026.12.20.05.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:07 -0500
Subject: [PATCH 1/2] irqchip/aclint-sswi: Make the old Kconfig name a
 transitional symbol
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-riscv-aclint-sswi-v1-1-74488c884a39@oss.qualcomm.com>
References: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
In-Reply-To: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>,
        Inochi Amaoto <inochiama@gmail.com>, Conor Dooley <conor@kernel.org>,
        Junhui Liu <junhui.liu@pigmoral.tech>,
        Anup Patel <anup@brainfault.org>
Cc: Radu Rendec <radu@rendec.net>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Guo Ren <guoren@kernel.org>,
        Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
        Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, sophgo@lists.linux.dev,
        spacemit@lists.linux.dev, Guodong Xu <guodong.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1801;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=JN94Y46H0yOOF4YVcEwryLLBXsXAWsF0+Q9Vpm18MHs=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz12z3C7Y/n13XNmfOp28/0vNT3i9GsxwWFw4NfCXcuz
 N0kkmfUUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZsJThnwHzGvaADz5OHpcu
 brT6/726SD+bmT3/ULBc+Zem3zU/lBkZJheLb6phvxHR9nv+dn7ZiycPrO6ZdE6qrfdELSPTHAl
 zFgA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: yBS7JnQCsxxGPcFK5xU5gn8BoZljUHkz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXzd1rmM4hNgXT
 Tq2HHTE4xDxHDfyjBx0hVrtSGUjNhtt92OqlSLoCnTEYw0oS9bms4E1pQ57hBvxdRaVj80SP/7V
 qvsE2Cx8gxkETqtEiDh0VpedGoJYnwY=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27db9d cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=gNcLsWtmOGy9LzOdkx4A:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: yBS7JnQCsxxGPcFK5xU5gn8BoZljUHkz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX3124sUSXxO95
 xR5OaPdtDG8JbEi+qXizTEy90uCS2Cugz2K3MzI/btzVmPVyxmtd2TQLHW+0Mj260P3BckGDuDP
 g7gC4wFdVvGjk1FFREoN21DRxL5ghbXIQLb1Yt9jC/QWTEPyLJBvh+87GHEcat4pC/4ODluqc/u
 iTMC6qXwZftx30cBpUm8C/K+pSs4xUx68w6aba05OLOHLJ9L19PRgy53aqkR96+YJiFNVvCpTcc
 peqIfTQpUeExKtcDzw2cBT8O4a8mXGg3kzzVZMUyboP3/JrmtMKE9AMmJlWcXHJ/RwEbQR4X1Zg
 FVKAXH40PLQfy2Wy1dxFdI+H2eqMUE7OdRDY+hQ4RtL2dC5oXl00PGka+CI2NJo6BXbIr1XIlMT
 //Vgt+ix09iTl+mr/SZctJ7WrrBRParcpwigmhAY5n+TF8ZvZkKivMfWZk9sBstfyFBuYM1B+yy
 FLi0dxt2CcklCDbrbgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and a configuration with
CONFIG_THEAD_C900_ACLINT_SSWI=y ends up with ACLINT_SSWI disabled.

Mark the old symbol as transitional, so that its value becomes the
default of ACLINT_SSWI.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
PS: the 'transitional' attribute did not exist when the option was
renamed in v6.17. It was added in v6.18, by
commit f9afce4f32e9 ("kconfig: Add transitional symbol attribute for
migration support").
---
 drivers/irqchip/Kconfig | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 136bab41f8011..6620cb7586362 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -681,6 +681,7 @@ config STARFIVE_JHB100_INTC
 
 config ACLINT_SSWI
 	bool "RISC-V ACLINT S-mode IPI Interrupt Controller"
+	default THEAD_C900_ACLINT_SSWI
 	depends on RISCV
 	depends on SMP
 	select IRQ_DOMAIN_HIERARCHY
@@ -693,10 +694,12 @@ config ACLINT_SSWI
 
 	  If you don't know what to do here, say Y.
 
-# Backwards compatibility so oldconfig does not drop it.
 config THEAD_C900_ACLINT_SSWI
 	bool
-	select ACLINT_SSWI
+	transitional
+	help
+	  Transitional config for THEAD_C900_ACLINT_SSWI to ACLINT_SSWI
+	  migration.
 
 config EXYNOS_IRQ_COMBINER
 	bool "Samsung Exynos IRQ combiner support" if COMPILE_TEST

-- 
2.43.0

