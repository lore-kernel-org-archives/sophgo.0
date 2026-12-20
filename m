Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774232;
	b=zAfBz8NHSzO9XjwTISOTaBJVY45u3d7aKJJzBdNiXoQHxAxzhsqUi+JDsiZXXTVVihnk
	 Csk+X9Z/BaY6AjHotb8ZcAFcCiVeKSnRzHQcLbf5ObKZa15VzuYo6Z5MIUlGskZDJES/e
	 xUHmM+B9dcAd5wFRREEt8H3oC34iEX1bYZK/hh6MQ8ANWKHxM+nkM3KZx1gZ+oAtMI3n+
	 2CfbVPkGMRN0XztwkCMbWdTW7bQXyODBC+BDBStvF5q2C6Tp9VEd/4zqlFo73InXutmWH
	 TqR/YfCC7SnZpGaWl1UW+aza+OfCfQ3QzGUiiXSm7EqbfMmkaEbdaNH/kfPTC5LiGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
	b=Zn2XzReW24D6qzQ5TJcJ5tl6ZC34q5Fa+D/X4RrX6Uj8DA3LvLQu2OV3HSQ7J03gj48P
	 7T8H3xh8aLyqurDwd48e3O2fPhAccZ6zQO57UbnUmBA3RtgS/xDVqJouhakBJjGtZjPSn
	 byD4P69Gq5OuL2JK0oa2ohREwvbkUvBd4LavQBkyk6Ebmk4YQeYlJQzlmWOnt9LY4Q1RR
	 aMsGtDbTIqhSvyqBgM4/i41v4xF4hROnFd/F52iL23sGMWF4DDbdytbusPFSKiu2meFj7
	 66XdWw/gJdSe7kSOu+BdDKLvUBDsPDUNESCbiLC5qha0PGL1x7zSUKt3hEFoectBigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Blu5C12T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brbYFthd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19581606A32F
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19581606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Blu5C12T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brbYFthd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pbmH984293
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:43:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j6by3Ezy66q/FmkyNlp2vI
	Q/pi5Vx9tpLN2faqeJZ70=; b=Blu5C12Ti9LrjmgR1mFlkBpOGf92N7H7nBj7/E
	iOk8Tz+9p+2/SnZBD3lxex6VmG+cTauubME91MS+TSYN15prX3mRJxUugEvT4WCY
	tdZKx/38+2PkDyNGXS1rkool17YkJKGv+gLnrirLpZrOInXAh7fs3OL+FMra4OxM
	qwQeyrXh1xtzszrnIbKmD1aiMhugywtMcCqpeGIrSyl9BDfxPB8gH519HjF/Py78
	mcb3hxO82s3ScN9BNWA4s+tiSiUP8cbWdNBTIe3QSh1AUK3kA26ap5rXfYic49Zw
	a3sdps5g3l5yMBRJuafMUmcDhTJw4kd4PdkRin8ay70L9owA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uk5jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 13:43:50 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8df08cdc0so22582677b3.3
        for <sophgo@lists.linux.dev>; Sun, 20 Dec 2026 05:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774230; x=1798379030; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=brbYFthdDlx1Y3/waXYvyxFcUEeL0pbGSmrXdo9K0a08vPW4M7qn8fqibYQ/ALzzF5
         FaotsacTv/R/pVFzoo+wZaP10OXkB9nsPRfcRj1XsxfRJKOnaw6IJhqY9OoAbWdhIzk1
         VR4Vg4gfdx5Df6ezuKDEscGiLz+5WtSYh3y27ah5Kn6Hl0Ek+TmH82YY6nBxdK1OcJXe
         bd8Jym48I/kgFaP1gtHdzPlz5xEdTRM+CuwibpBN+63G/5mPOUAUj854mM8LNZjDYhrH
         2W2CjLRjoAIutL+2Hc+S3Vnte8dWEHCqe3lDUpQiIhYWS/DoD/VBsJaEYS7g4kSU02Jj
         ou+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774230; x=1798379030;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=sz/E+G+wLqvS0oRK/WTzmAMtPSJ/Sn8Xh9rRAOg75He4BHhz2HB4F1PNVo2wmfeMvF
         DUaMihE7wQrWPLzszG5OpRpwqiWSbloJFG5cyGo+olLANiQ6Fsjz+JOVuHn9amsf+Cz7
         Q73lGg/IUaKdw/uGj3LqhytUsYyunRKO6Cqo+pgmJEu5EuCa+VxQ60TOUtezxPYxjy+g
         6ZB2YM3G5ZykaG0CADclsOFMzD1PBEjI/0m7VNYovsRMuEWKnvIUPH9BduKDEgYvx157
         Nr36N2tvswQAfedTdvkmAoDyAMPCp6kM9BvJBaLKnpJM8BUUFJjxNZq3cCSxU44LU/7u
         WxhA==
X-Forwarded-Encrypted: i=1; AL+hErHjP5CFcHQ1GmaO19zCr3fvqaa6JFe0Ycv6MZqa9wCjWC7CJX55bynbc9KOljNYytUhfAwQ2qU=@lists.linux.dev
X-Gm-Message-State: AB4q+uEKJ3qJRr8gotGx1K5ibPYh/1ZGR1irUf8sVRWv0FmemNCPdGFg
	IFPe1B6q0XYbm3BEFfURLDBOJ9WJRPeFr7B4QiBxMxvGGgj9sBoODpJTkJqLAFl4KZ5FPIEq1qS
	uYh72OZlRi/uJXaxT5OH7ebnpVhNb5IvPL5UUr7myoXyeC20vM0V3yd8QVsQ=
X-Gm-Gg: AZFdTZfPTN7IDlT5Re+WEtnyYfj9znZmjjSbDIZPIGm+vE9vquaEXEdzW16iCgjqixI
	dZ2q6OWCM3MycQuMrOMaX/MyYD9HsCCTKOnQ4D+HCaYpZImiZhaEmTHWqxtsmtR8B9dLLQjEcCK
	voKRPetwFkQN4Lu/XoYFGk0XZfl2mXPXkD+6+JjDOCemzRHjjgCgJKrn2U2QgrtbsWCILtA8Ejm
	608x3WbzpcaErnQfiNsefC8yJuOmEf6WK1Iiiq/VUogeAYLuftlY+XKW9S+Dt4yBr9UaQr3vxII
	PdmUs9Ix9X6DSp+0Pot+/UmNcGsyF86oGF2R2dqm6fiES0QOANgJFqpQHmZwXwaoX7zrrH3MVzf
	VKUKVYSwU558bd4OizGWMg1rrqIfFd8mKmaHjoIvyofDPFLpX1l8bf0nMhUYFU6VwrWg8UNimpX
	kNukqWBymdgMNXZhB9eHrI
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396627b3.24.1797774230144;
        Sun, 20 Dec 2026 05:43:50 -0800 (PST)
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396457b3.24.1797774229408;
        Sun, 20 Dec 2026 05:43:49 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm5274937b3.27.2026.12.20.05.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:48 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [PATCH 0/2] riscv: defconfig: build the ACLINT SSWI driver again
Date: Sun, 20 Dec 2026 08:42:06 -0500
Message-Id: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAC7bJ2sC/yXMQQqEMAxA0atI1hOwRQS9irioMdWIVGkcFcS7W
 2eWb/H/BcpRWKHOLoi8i8oSEswnAxpdGBilTwab29LYvMAoSjs6miVsqHoI+tIW3nTkKuchdWt
 kL+fv2bR/67ebmLZ3BPf9AAohSLB1AAAA
X-Change-ID: 20261204-riscv-aclint-sswi-f624f1bca9af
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2373;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=RH8IGhaS8UXqAACP65C80/pmJcnV7rqKu5c7j8946Ho=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1220svzY87f535dvdHfUOuvY/7S5xp8TP+Zi70fnnU
 7Hlc/XUOkpZGMS4GGTFFFkOH23J3vrKJ9r3OecPmDmsTCBDGLg4BWAi/5oZGSa8ihLf4e1pnrCw
 Q4Bf9o/Ob66Ay6XVsQJ+Ae97Z8z+F8zIcLZDstbrZOjyJ7+2yt6x4NxzrunblinH1+bl6h/bt6J
 CjgUA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX+WsuceRDwe6h
 isdekR00Ru46sRw6445tS4fu3fuYe41BwIBczyAIn/1qaaGZfJQrqEKjZhVLdZx56ujQRSgZz9p
 cBTDFQORC01HSdUqhcbWnGq8/wmeP6jvySG/SYYnWMGPi4C2e4tlZ9FJB2ZLya05BiKYTXIr4jo
 k0eab1OnbnXg9Bx6uTOPVW9q0x/G6C4j5PqEBtEJrvUwzA/o6+4eqO6YdEja60HYoFy90Cvg8vA
 uojIpPo0WgCka/aoUPBtJn5PDt4clSTwNpbljGEn9niugWGVWG3H2uy59xrXcnOcwEsYB4EUMkW
 7t1VayDbfFr/ud3gjSRffJOV1/RWGF9K3rel0pBGneGCfaWvQFnS8OxuImmJGQ8/K3ncKWwKgtL
 /C+jgCP9UdCvWHhC6u2Xm9I0KpvPXBNWNk0JGNad5pkLqnBa4Of28+zMjEFcLrA89AZFYehbcGw
 lD3WAddoLv5oU7ckloQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXz+C1QsuXZEPm
 +kXb9fZth8wM85hCS/F3WL1lXNiiP+95sZn6FkHYOILNGura8sUXzgiZvjTHk2w3mnwr+JqvDpS
 wSzTYtbg3jHY7HT2zaQLYl9bY0nz188=
X-Proofpoint-ORIG-GUID: YWfgwXQw8hKBbUgyEgr5s8UFxCGOIlpH
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b27db96 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gHkkM5gKTUV8O8rn7LoA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: YWfgwXQw8hKBbUgyEgr5s8UFxCGOIlpH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040

The RISC-V defconfig has not built the ACLINT SSWI driver since v6.17.
Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option from
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and the defconfig entry under
the old name has no effect.

This is the separate series I announced in the defconfig cleanup [1].

Patch 1 makes the old option name a transitional symbol, so that a
configuration with the old name carries over.
Patch 2 lists the option under its current name in the defconfig.

Three platforms have an ACLINT SSWI node in their device tree:

- Sophgo SG2044 and Anlogic DR1V90: today each IPI is an SBI call,
  which traps into the firmware. I don't think this is the expected
  behavior, as a trap into the firmware is less efficient than a write
  to the SSWI device. With this series the SSWI device provides the
  IPIs.

- SpacemiT K3: the IMSIC provides the IPIs, and [2] marks the SSWI node
  as reserved. With [2] the SSWI driver does not probe on K3, so this
  series has no effect on K3.

I have neither an SG2044 nor a DR1V90 board. Chen Wang, Inochi Amaoto,
Conor Dooley, Junhui Liu: could you boot a defconfig kernel with this
series on them? The boot log should have one of

  irq_aclint_sswi: providing IPIs using THEAD ACLINT SSWI  (SG2044)
  irq_aclint_sswi: providing IPIs using ACLINT SSWI        (DR1V90)

and no "riscv: providing IPIs using SBI IPI extension" line.

Based on riscv/for-next.

[1] https://lore.kernel.org/r/20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Guodong Xu (2):
      irqchip/aclint-sswi: Make the old Kconfig name a transitional symbol
      riscv: defconfig: enable ACLINT_SSWI

 arch/riscv/configs/defconfig | 2 +-
 drivers/irqchip/Kconfig      | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)
---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261204-riscv-aclint-sswi-f624f1bca9af

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>

