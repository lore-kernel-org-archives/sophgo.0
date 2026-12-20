Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774244;
	b=nML+cLAlQXEKNxwyarZERgAyvJnJQwAKe/HwaO34VUK1GvZhXLh7Z3ZmLiLp7rMzjTJ3
	 kNgLk0s1mMQMt8mo6M/UUyiH+0eAXfi52jGBDLfTVXK/lSuzf3+pbiXWsjvjUhNZ2l+WE
	 AkX1ix3U98VVNjU07elkRV1Db4a1E4eIqZCvxj8bQo7yDzYOis2lc3V54gRf9qQjshC7J
	 4g9olbasBd7XeS7yy1lxQKwuWccS1RCWlOWscmBO+GDecxZ4aRs5EvqopOHMTOdKmEiZb
	 d4NMi1Wi0XlatExdMSllPwAXaQHurh1gkvJAYao0fTdCFdyZkmJS3FUtULfsMQmwupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
	b=vu6Ft+RhWcGFDbiw21bXuF2aAMowAWCQua9Z8H7YvF80JzvbDTgQM5iLG3evWhgu0QHF
	 kwloRSR8/KljnBeYbXvSTljzSkoc7H/Ob9bPHIWS2g+QkZarNCuCLQMnjaLOvJZvQc5nF
	 O8cnviBOdO3iGDaERzpZhfncefH2LEV4YLIddHdOjsRZTtfeMTWWl/V9h2woOjMpsPQ9F
	 KXC9GEd1+/WfvbdrP/8mjE/BLvs/qDzJBST8hoTnISRKDVSSVTo+V2iZp42IRD1BWXJmg
	 H/EONp8zVGNB/54+GlCijrp7+jAwhsvitsED+IgG4fNM4fmKVikV1V8yKdcZh4FNSSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6SARzV4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhmjvxke;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA93606A31A
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6SARzV4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhmjvxke
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pe9c761611
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:44:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=; b=P6SARzV4+xzcUe/B
	xOna2SNdPDJ9INNA9NKJizXQ5wRUI0uhf9vQh791LHpZKF++yjwCve7jnIk9txmP
	t+jFZRUXFGyBoCyUsiJvZgOsKuv/GAF0uFwnzt5GbNmgO5MJ6xMsjIJ9ypiyiMHT
	RfdWczP+f9KDEky+lwifYQOIsl/epMfe+yWlpxfJHOczYMiVjTJC/0ONBO4yW9ut
	LZJz3UvKC2vrYFtaAT1B4gotigk3VW+/dqhbQWra1wsrOYMuZ9mso+49NKQwFzgB
	a9BIIEWPoCMNatSfR/G2zjOgGqU57H3LjAsLCLQf9qVMVC5kmdi9C+tzlKL46qml
	Uy/Xrw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyk6wb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:44:02 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7c709b68cso49237287b3.1
        for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 05:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774242; x=1798379042; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=dhmjvxkeDTBi8lBlWzux08MSvMftl0kEywds8AIcrP8xwSJnFuZeJUex25Vy+MhvDi
         EU3doZ5y3+XRGzIroOrU6tj4BnbQUN1sYj8c6BgCP5qlYJNwGv1klvMKtfp+FgLtH7lU
         f5pnGIfg1eF2ym3Fuw+LhuGYCSZaPK+auq0giaEsi5B92mNeLJANpqSU7EI4apvdBwfp
         +HvuKH4ia9bkETsSdF1xVci8bLVs96shURXuYoZNfvvW3LubcNibXcDt4oRRIOh6N69q
         dfDENdajK2Mv5gPfp7uScy7xBg2nKQZDmsSFoXVCSlhyNsajEivtN6CalNRYF6cSZtcA
         Y4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774242; x=1798379042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=zdzUNorVxDrrHz/jFtYR/3G/n2L6raGk2Lp4m7OVNU+Bxz+9aqcu8j0HQ3iUtiHocT
         CHUwQJjiSaC9UK3+6qnNV+eqcfH4WFhSgmrxFrIc4uHocaw+akV+yMFwvJap4RRzSenr
         zdwQTYe6TGApl4sJiesiHwsvvPwlQjSfmSHaHFhk79oqI2HKSZbyYVFfiPZ5ynpzQGay
         tvZoQogXWqlCNCC1RMOebwAArcrdZ/3Oox5DaVCPfOLgHljf8Mi4Lel893ayJY2NwjT9
         W3BnNnDHuLRNjgrMojV7Kg0A76n8tZp6OrZ799eqtIU6b3Pqjqk29/WlL/mTnV4EH8Nw
         WxHQ==
X-Forwarded-Encrypted: i=1; AL+hErGLk9mXknY+thbK2VVxkcVHUnRAMMqsMUDvkisHbVXVSLWgRHAiFoMxXHLX4C5VTpCkV+E+A4Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uGAQmvqeIhM92s1r8ithU6M6ggGibm2vTlBe4SJDUqgwdX/C4iS
	ABQemUcfRunwVlt1GUK3mr5ERLfaFCkrRy7D0QlcHsUzXREN0C1Ixgki0qqpyDQp5yORcX/+Ana
	wMapHPEh6stD+9jd/b8lnR5YPvD0bB7vidUkJiVXDQoab7icRCcVjiVGAZJQ=
X-Gm-Gg: AZFdTZcMDLKYLj2HM+MP6CCfZKkEmhJTky4aKhsR7j565u3YGwadIW8U6k4xjR0EhSO
	8UYTnRuqvsR0XG/6HHsk2RvVOolAMoEk2JUy74PRY5TtumBQSOkdFZwUT9iMGa+4nvUdOsyP+dQ
	gCZaa78KG+X0jICjhsqz1waMpnjAbrduN0QYEQ8kLWPN3+0lHyv70xRMASX9kkRMYBU0stbQNwX
	sSqkHCY9UgNOv5seIDtZOtq3CUyQ8NaS3D1bCmARNhHup2YDjiQmFroxG3WPW/dyZv27iAmDn0+
	TTeeRkqGoud4B5jAfEg2xtFvJ1Swv1qP2To1RnycD24pSSaWGdYZqypi1ca7RZVbhvorF42L/7N
	7mVot20N2PwDAlPQo3i7dHzP1h49spCWUKMB6IeV20HW/wSknHrwI3tRC8DkarhLA5TrO1qD7qm
	PJt0iE5e7kdPySj8vaXGXM
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298177b3.61.1797774242014;
        Sun, 20 Dec 2026 05:44:02 -0800 (PST)
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298077b3.61.1797774241384;
        Sun, 20 Dec 2026 05:44:01 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm21056427b3.24.2026.12.20.05.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:44:00 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:08 -0500
Subject: [PATCH 2/2] riscv: defconfig: enable ACLINT_SSWI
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
Message-Id: <20261220-riscv-aclint-sswi-v1-2-74488c884a39@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=iWL87hoHq/+eZ1oy6koppVbCGcaR8MRhdhpFFsP7q5A=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1273Bx2Z2v9j6+PDVXDvlU8nX64WC1x744c/at7St6
 8LfXZxhHaUsDGJcDLJiiiyHj7Zkb33lE+37nPMHzBxWJpAhDFycAjCRPVUM/2xNTY7FSOx8Pfmz
 qyDf9ovdkU56K/t+M229pnL0v3Kz8BqGf8odm5f/a1r7i+tyAtsK/fLv9Z8eH1Iv2ZUzb0KP3kL
 7P5wA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX6WF08bTR06hZ
 LVpUCuPIWvmVbkYoaYXOeGoicXR9ndrFMmox8CMYP4/l3Wvb1OYJBZj+1PwvU9vTstqeODiqw+V
 vDOTQ7xiBaDuUM6kEHyyma0oVPJ9Bag=
X-Proofpoint-GUID: XZ2wRm74onLPDgn0R1w3mlZZfe2r4gjh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX5Xnzk/VLPJZ4
 5mdyb3ImD++TthS6jD+OM40rzyv2rGkR6e1Qzg2iSygoH1S3SGlv/wRZwEKJhzSN4VcigJVXHGQ
 PF9iiI1rPPuIN1sbXsoIIyvMHPocZF25sGNCl5QVys1qyDbK32t30TyYb6yIULGyHp+XUeP11HA
 JJ1Iehc/kES8aiiCUkffts+SHZJXQGja3z03/bIBTYmbvMeNIYGOTNwKbkO3htC5Hz4blv+1xRi
 CNPXkQoOURyxGxzd7vm5mnNwveBz9HMcljrNWyBLGnQGrIau32YaynWixxvIzou7bge7eDlcOgN
 ZcwAVaUKfrnvWPEj50iIqyw2rt/M4bjMpzkOyiEbXIQL0/w4SwSc5h/SwBSOa+LjN6Zsqn00lzS
 n48mR+6TIsWeDdl+T7TBcPga8HV0c164hnUJGz9D2yP2zoKo7Dnr6RUV7XHn+3Rgo5fo3qtUk/b
 GPtHCa0IxjdQKICkuMg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b27dba2 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=AxKWgsLTJUqlUM5ksJoA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: XZ2wRm74onLPDgn0R1w3mlZZfe2r4gjh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040

The defconfig lists the ACLINT SSWI driver under its old name,
THEAD_C900_ACLINT_SSWI, which has had no effect since
commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option. The
driver is not built, and Sophgo SG2044 and Anlogic DR1V90 send each IPI
with an SBI call, which traps into the firmware, instead of a register
write to the SSWI device.

List the option under its current name.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 25b1b8f885ebf..da005f9d2cb5e 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -260,7 +260,7 @@ CONFIG_PM_DEVFREQ=y
 CONFIG_IIO=y
 CONFIG_PWM=y
 CONFIG_PWM_PXA=m
-CONFIG_THEAD_C900_ACLINT_SSWI=y
+CONFIG_ACLINT_SSWI=y
 CONFIG_PHY_SUN4I_USB=m
 CONFIG_PHY_STARFIVE_JH7110_DPHY_RX=m
 CONFIG_PHY_STARFIVE_JH7110_PCIE=m

-- 
2.43.0

