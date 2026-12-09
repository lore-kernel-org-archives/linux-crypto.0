Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843939;
	b=X8NolHtLjPvCreHBhe4pM3ZV4KjP7G+eVyLH193j4OFnowhUI4emlYVAPIyk9Ij+KNaI
	 FWB+J2Ye+rd4jJ2SZukSeYfMCZOyJPf2tA7ayc52Z53dexqTFEhCbR5V7jAYl5NRsJPM0
	 ziJw/efZgfnSzqX0pHdTLzhVKoMcJUOiV6AMapEfaRgxvVN7qMf94iIgK7MC7tQZoyDLB
	 KUtxzMH9frSRJgIEdp2jHr6Bgs9aejqZUQ2ipKF0Eb3eR0MwR3zXgatwC7BPIVFe7uYHf
	 PIcnKqer7C7qsN1OF9M49cKf8XGGG5KhoG+QyCPJBni0jl2ponZjp40hUaBemRMTN4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
	b=hapaNPXOKUMguSwLshO6AZoZ3JUq72tlySeqmIldXGrDoE2BCDOgp0eTOTXUO2lrL5+T
	 dQf1I4ldhAafG/JnoAVqrQsldFQeaTyWFrGWqowecb8fG6UtAo92/j9pyhHmO1yzyIuaj
	 RWGou9dAynGoYzzIIyY0qJc75s8czy9V/aUTiWEAYHB/BL+6Gvem5QeIoGMS6Y8rSlFLm
	 1a8O3r6nUH42ULv2URzGggi9/jLy3oaar8M4uAQQPwYuNQ9GdeERD1y2i8gW3GdHl/FRz
	 Gi+oK8tlqeUdK+hu7iFbn5UkvlvJiv6gTEvNpl0N+3IpI8gRE+P72T8eElKsjSbt6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTEK01Iy;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389E8606A6B3
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 19:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389E8606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTEK01Iy
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so12149421fa.0
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 11:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843937; x=1797448737; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=wTEK01IySOtN2D1yd2fqAKzIevJpPgVbGA/oZtmKE9S6F/NNI9NoM3RjiXj/Lr8zMI
         Uj5mVapAHZSzVBG1/YIWDKW79ACzsOiaB0cJoDpYvr0zDjmhy1Za45y3or/VRkndisc8
         AnA/mvfOi0BS+iHrhPQsAcl2ZTPEIFe3c8IjOuVPtf3Iw50K3+t3d9n3PhnpZZsw90hR
         S+MnlZDMViCE9DVXDcVNa6Wwlz6vB6/3joamMjREZjjgLDf6mNtVFRS5JoavHNNOgstV
         NXBg6Y+T6Y/46EgLnpnDECjrqGNTh4DKu5EkKY8NH/MFlK0pM2JeQ189GesBU/rE4F1V
         vLEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843937; x=1797448737;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=CY6IbyLnMUDhaNTEw15HSGaN/ejADYnKL8P6vTsjwkAMQYid+0lIUjrDo2Zpe8SPK4
         HHowu/JKCJW/g+0xwntRtPtKOTDrTcO2znXObEQT8rbH5X2DDvR9oH/L2UH/ux93MLZG
         W8yB3FJYC+oZCJAGszwj7y1ou0Y4R8a06tIx/XSjo2cnj0mjuOU0WIPDZmCdU8YEzhrD
         4bv0yAv6LuDbZQX7SCA8MdlIhmsnKgkURcL7lm6esUiBsVyLKrHmJlHzIqImlureMZwc
         ScrWYY4Iu+qEjabenJKSdSJAiZv9apT9OCRuhQwxyAarRzG4DnrrqbRhAs8hTYaos/AM
         8JVQ==
X-Forwarded-Encrypted: i=1; AL+hErFzmbBnDiqhg8K2kKjp6o1YXBf4hw93bWniKwdqfoRZe3zLzViOPRyfNf3dpw9dI8y4fIx/CZEwH3/b1G4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFU1Xkt1ZCxhg0ic1aB8Ejpk0RlJ8OyJ7s9+iXOncUBu4q4e5F
	0Es0OQdjPfBGZEn1zwKFeygs9oEiZRaejxRq34mvqgnQ4txa8jyS6tSg
X-Gm-Gg: AZFdTZfavUaYYud9A/1EwdrtwDMyYU2bY3HsByw/DhGwLZaJ1AY23eUSo5I7t3Z+mew
	6w/881I2NrJqnY3FMQl+Qiu2vfY9Cx27HloGbaM5kPY9h21M/jCNBK6BNbqXwF7izC2slwFl6iu
	6NC1parkzGk555B9f0m9kGkzxqKrgPWhc+1kyKKCAc1Spl5EfdvX974kbtAPytzH73i5SRSXpIt
	w9h867o+OtdrWRSjQky/ZEQbxCF+K8uEbHS0KiIufRH8fV+PBDuZKm0wwXm8LXq71LZ/49GU0K5
	YY99OY4O2OgxggMo1Yxdh2s2eUXp6gYQQfWxD3nz1JKGwr09F0D9YiY/hiX1bVxlYlcC1nq9WHC
	Qiip4phfEbu4IMRQWMvbWI9Wg+oB0LrfbkOFAP/iRyhmRyNXlrsxSPjLK0W3osgHauzn3/Pb7ds
	8NBMmul1CbDbM4BucFWqxpmFRmRSBEFJQs+ubxHPo7KPZg5kpPVTqYtbsISIixShKoErx/FK2bL
	9PXGrtVnIYe+RKVPKEIzR1a2n7hNXCPz2DrEo/rbDmR8uGj+zZ+qUIjkF1hdNjoOTXLM8Y1bV85
	K+zPVVR/zbLXuYlvGKcY1LoxEJ+5TXDkGVKlmeXb/d6g7pdLzicFE56a
X-Received: by 2002:a05:6512:6ca:b0:5bf:f5a3:9a1d with SMTP id 2adb3069b0e04-5c3b4a208b3mr942417e87.7.1796843937401;
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a0a5sm6765541fa.12.2026.12.09.11.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 0/3] hwrng: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The CS7542 A1 has an Elliptic random number generator that returns four
words per request. This series describes the block in DT and registers a
polling driver with the hwrng core.

Since v2 the driver acknowledges DONE only after observing it. If a
blocking read times out, the next caller can complete the outstanding
request. A read that already copied a block returns that byte count. The
binding is unchanged and carries Rob Herring's Reviewed-by.

A register model exercised blocking and nonblocking reads, a completion
arriving immediately after the final poll, and a partial read. The
driver compiled for ARM in the Linux and OpenWrt 6.18.66 environments.
The timing tests used a model of status and write-one-to-clear behavior.
Codex assisted with the review, fix and tests.

Based on Linux v7.4-rc4. The series applies independently of the CS75xx
platform and clock patches.

Previous revision: https://lore.kernel.org/all/20261124-b4-cs7542-trng-v2-0-0192937b44be@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: rng: Add Cortina Systems CS7542 TRNG
      hwrng: Add Cortina Systems CS7542 TRNG driver
      MAINTAINERS: Add Cortina Systems CS7542 TRNG support

 .../bindings/rng/cortina,cs7542-trng.yaml          |  43 +++++
 MAINTAINERS                                        |   7 +
 drivers/char/hw_random/Kconfig                     |  11 ++
 drivers/char/hw_random/Makefile                    |   1 +
 drivers/char/hw_random/cs75xx-trng.c               | 188 +++++++++++++++++++++
 5 files changed, 250 insertions(+)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261123-b4-cs7542-trng-1a1b9f1cd392
