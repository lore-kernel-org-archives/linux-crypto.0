Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035054;
	b=nX/NBHat39kjxI5zCI1OEEv01oIyKMKs+OO7pmulBDrNq9X3wYx9hWdsU58TAqbtZpRr
	 s+iQm8PH41FRXCaZ9CYubmm3PT9AFRJb0p3NKUq+pmVkNDSV85Nopl8sornBfTykFGXpm
	 a+tK0jOFmkmZlmfXiwQmBzh0z8udNJOi3cFXzmK7246nJSS10AAjNsyO6SMJ3+dXU59C4
	 2i2moOShGUcdxdaLhR/mAcmSC0Ew293Lm4mHw5KcnyTtEikYVq/5mThHcI0PpIgaey7cy
	 0J2H2P7ITGqR3onZCyih59xUQpvg9QG7lYnvpT0njNwGdgvI9+r3nGCrtPy9MBSpvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
	b=M74ofP8C8/YJ3P02U6oXK0jJfUk3dJOy1vrnDEVUmTmkA3WgUQ5dCWg99jstbcTakkDz
	 lseOGhVLhiYx5HBb5OCLVY4OSeAuQhRU2qAYTJ3RetBZA0jIsJP7icHRImCppVIiVowrx
	 JvGKH8CV76XujbLs4WMZUcq3fdhexoLLB9NcfbtS8l0JoYYL7F9ekIZeOPR6Z7Gb4JYRa
	 J0f9ztsK5xWm2fIYxRNQeXsHD5E178lBLg4rkrw8/AWnPPWojkl99v0xpi+FijpGn/byR
	 UKDqwlZ2FcILSEndBi9rR48j8zXtv6efo13fvbcPGU9RS9KAeQ79BMwFEerQ/lB8uRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B101A606A6A2
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 10:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B101A606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb61185057so65031705e9.1
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=BYI+omzHkVFM/G5Z64YbRQFULtQJ3Mcwr13+yvEctRTDcKHZNnh+FYP2jhnw3ATwXT
         BiDYHImI/DCrx8EM5T5fSw9anqoP8s7HFa8OhzRuA/IM60VhQe5LBa7jSREPTnnmQbKS
         MpTTs3Edqfh6tpQtQEjtH6ux8IEvf9NtSCv/4p+03zzpUo2scb6w6OY9sSqD855kvvK4
         6oRtsIYA9QR+bbF3oDXdqhyyFvhv2LSL8+t1OK7xHpk/WLF2X9h9nR10MNwRKo3qhg6X
         lUK5zy9asGEH4zXqdCPsSZ7c8sel0Y48GICv17O5Z9Q0RjaP2BLHyfGGflFcwdgpZ3W+
         QnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=UYO0UfYhXdkbsTrWrshmbbCIkTr1p3p5Qy0GHu8waXxoetpoUXKO9Kgmj9hbwbW9EG
         V6y1hdPfzkw0rcGKUYw2xXd7oDph7RX+yUdLgllwbAl23WJJyUZqvxwHpyulBRC+JUwo
         XDG7TUWcquf08Yc5txHYUY0t5mnaTYdUcQqM6kZwlniyKwrL5rLXfmbaP73DhmD9TUVu
         LS82AT2PM/SAvM4PbO7BLLc3JJu8dFMIXuAVzbEhlEr9JAbWIJYE9DNQAgl/X46T8D4/
         /GXnoJAA9ahpdX23kllWqSBeL5mbLa+zuR48UN+RgIKUdw7kBHu2BM16XujLWHdx7+2b
         fo+A==
X-Forwarded-Encrypted: i=1; AL+hErFBeQglyIwnGIpdLhb1ilRlVuTanr9ChwXNwsqczGv5J/0tg4/yMh/jmK0HPceLiHVwz69BCAsNfQE0vKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cJSKt65DdBjBv9S+utbDMQ+F4Yb0JkWaSeh1k9F9MTJUlPr4G
	JLNDd6GVGEWWHVWpiFygjRucW3DkAuwoAu9qcoDeXFTQVeXWMi+18zdH
X-Gm-Gg: AZFdTZcVCSYCVXKyNbKBh9wm15Rw28MPPagrMprjcgbDUn6rPbhTJwHUO9APOE4dvZj
	Or2vNsia6Naqydbq/5p4wUVVu0l7w4x5K6nUpLZIEuLz3zeCjzor3sjcCHz/jWP4BLqMpK8q+KK
	X3W7M5dnPANW4eGlB360MhvYlghnX2VXt+JWpHQyF3axReiEb/7LI/1WGozkQD6jdV2AjbkITfr
	E/wvdyOR0XgoVJ/yWBs8JbrNbbw7leFM83DHm4YLSqoPlB39dVIm6O5JnXRjzx9hutLdqwB9hw1
	YHjqVkal+1DMY845LpbxrPMBtvxl+jgSD8WEfTb4oexEvrdCBgnxqxFVL3ROis0aniN6pimXF9Q
	4PIP4Y5MjqyXuMMaDSnQgANYGWzEj5wTIWazqhcoi1OKnwORMG2eiVAvUMbKGxku9ZIE+ytkflY
	cww3qnI2ROkEEvZiEgMv7us7yg5Zs/nlIB/5c4xRX5m3MgUyn5cecUMhITfjMiXaVSIqcNzNXb4
	VAiXYKlRbOBDefNXaOWcDKfUT8P4UBBGoYOCg+uqNE7UYWfcOObUPYmYX9hEMjEZnBCevrKrisR
	VBOfWwXgSVL82PPyptGkZPkro2w=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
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

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav
