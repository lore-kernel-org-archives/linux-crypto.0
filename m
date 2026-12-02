Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206693;
	b=OIx4nP+hr6oEkMMZZGk2RxFfAT3gE8hUgF8rVUs11djPxLYIPkkzGQ4d8Ga6Yjj3bYZP
	 JO/aEOlwz8HfbezCFrNml6CpUyLSucyNusb+7Qwcg0a6ApRA3DSsBTVNDORgBYLtTJvhl
	 ibfdsVjyVVrytKhNsIqyJUXZ4PLGOf+beR7JROSCKujeqHXDGENuc2K3k0/KTRN9tr9Am
	 JudjQBu0X+EPr5NlocOCaMLD5q+JBLx7/CuTNRjH3Ajs30w+W71Psa4S21aQkPYXrJNMx
	 +d1Oz3SZ/UVIEGyhowDIsL5eF8jltL8S65abAHIi3DnRtbjxPIiy8sH+Ei+lrifpG+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
	b=AHD4pKoWoDCjMmvX0EpXlkKTE1rQKY/1E9+aOfEatWJzJZqT/a5hkcofP1aSz2efEWWf
	 L7N7WyPCF6EadT01iiGpu6F3JiSd0JyZ4OOgCSwEeufIyMVZPg3+jvRj35gxTB3IDBGlE
	 5V+qDcCztAgVa+tvL67MFj3O4BqiRA6pcl5/s3czT2xv5toUU9Mpt3SPnjQo8UUW9ryyV
	 WQqczXePI3wAnjDVEmF2j/ulI8VIW6VzewFwE9fhiFJRl7pkSKBL/AaM75zpsp+V/CyRg
	 iGdoX0UfVBbsEkBUhuC9u8dIgWyRQmYuboO2EaXXeHCumjoLPxAQSfOwCyRmxaWpBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IpXB1n;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538D0606A33C
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538D0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IpXB1n
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so107706085e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206692; x=1796811492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=Q5IpXB1nOqCXAiFpcA9Ip+G/NyxP7UmnL4vuI8M+guxgyEvzTAGSpZitPiP8DKK74T
         sfcfZ6BQA59d2zW2ZQzDEc+3sC3pmrfSFpozU5Xkyt8BgZV3WXB8Vt5Vy0ehR3CISnj/
         V62rq7hKeKZY3K9Rw2rQZlX9Fow8mfuLJrWfrYAPjHR4UsjQ8Jy41114YJGNuk9E2WDD
         9D/HvryoXqXS8cicBVKQCN1JqideMWOovhXuW5NG/KKPvledTKLVqc1J5uNOVdz7TjCU
         tYZxAT6i/okMhoFT/JpIeAZMgcQAfFeL7DgFWrH2KjPjcobLfO1Ac9EwGwzV9CtSY1It
         TA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206692; x=1796811492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=NSJ2rGSB0/dX8QHddlMt1gdmgYxlpD3p0c7glM7tDY8uQyM0sN6L/Vt2kcJXTNqVqa
         m1C1lqAyO5agQsjVLdT9uSV6Kdaov1Bx7ZOgh1vjAZHGcsarLmqfFawP9Otg0QlPRfi0
         1NbvLuAYMANP2G3VA44hDWaX7SExDeil3bFwr/zKJ9EXJ5plKvx0G+e5JDX8l0JCu88D
         XuFwyafjEzLZVzRwE8TSKyJX88pGGG0LP4x2d1lc/ak4cTU6PEOqmmpwe9wI7hr172qD
         n5ymAz/m7s9i0R9Q2fZXQ2ncARVR3jItwZ7bAQ+l/6Kfn1OZopg6Wg8gLC1Q0GWJfRdF
         e3dw==
X-Gm-Message-State: APuU4Z+80YYBRwhIMhjCoc624UC5UIIhvcJn+0P7XZwMLF+AE6B2q6jz
	62tBmnTfnu7Q43OKJCnL/xVcv2yNW3krGcObK9qCqfyPgDo2QHcRio5zU2IhxhEJmzk=
X-Gm-Gg: AZFdTZd/fC62uBQv8c7I9tdwd6FQJRW7shR2x2afERxvIAp5WSO0DhwAs+o/vVybpF6
	m36Czyhuhyv9w51uB3+6jLshJMU8+lktf1EvDIayn3w7y2ieN3KGH0cyyUp8Do15KOfJUfVPHeR
	aI4L+3PT6Jusly9RgNbWZvPMXetliUDCxjZ5Mq/C4Ezil4lr/8tOT1cYebDS0FoarUdr+2OnrVU
	bL5H1yoidbUrlK/czeiK976dJ61WazEn2eJbw+XrB1osD1FzTFgZ5JYMQxO1kGp2zI8YA7BpAwW
	m3VSlWCG/aUneIDmkD78dxasRQn4h3cf0TGajxZpUbwOaVOVhF8ntX9DRc9m27f5jlHNtiw0RIM
	RYc/qvi6DwyNIuAcRFVLTf5QA06G+00BNwPcJWhgLXGF71CLAsZGpVkgljOQ29W343rWputDyLp
	7wVvwER2SJS8VqhnCQYmzUkw8KB1fN5MekZGXp2ZaICW8ROrsXBnqvPSreEGwLAniZDMsFmo0CB
	Ii4yeoH7TNaTCkncyIAbfwo8O3ZXlQCmReiWO1k2+WZIpnFmTmIAiONXwHlGefcfbEzsOCG2kf2
	aQgf0vwxdIQN2QCRK1beATtkdxemORZXLlkVFP+utuztrQ==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr856749115e9.17.1796206691699;
        Wed, 02 Dec 2026 02:18:11 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm430354255e9.4.2026.12.02.02.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:18:10 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 00/30] crypto: amlogic: add support for G12/AXG/A1/S4 and misc fixes
Date: Wed,  2 Dec 2026 11:18:09 +0100
Message-ID: <20261202101809.119906-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
References: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

Thanks for the review.

> I see here two versions clamped.
>
> Do not attach (thread) your patchsets to some other threads (unrelated
> or older versions).

You are right, sorry about that.  v15 is sent as its own thread.

> Incomplete DCO.
> Also, missing sign off.

Fixed.  I appended my Signed-off-by trailer to every patch carried over
from Alexey, so the DCO is complete now.

> Honestly, we don't do this for each binding.  ... clocks can be after
> interrupts ...

Agreed, the "keep standard property order" binding patch is dropped;
clocks are left after interrupts as before.

I also went through the remaining automated-review (Sashiko) reports
against v13/v14 and either fixed them or checked them:

  - fixed: hasher double completion / DMA context, per-flow completion
    initialized before the IRQ, key/IV descriptor sizing, CBC IV reload on
    every hardware kick, per-request key/IV buffer, algorithm pointers
    cleared on unregister, and the bus clock is enabled again;
  - not an issue here: the reported key/IV DMA length (ctx.keyiv.len
    already covers the CBC IV) and the sg_virt()/sg_dma_len() coalescing
    (no IOMMU, dma_map_sg() keeps entries 1:1 on these SoCs).

Thanks,
Jose
