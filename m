Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983252;
	b=NGB8yUqpMryCInB93n1j4RqBOgzWKR6r0vYi9mfE3HXFTIpJYxiEb5jus/k78f3oLNwV
	 To9yYITKclsgYdYLsr1j2KKNgvKGawMcIg7vYJ3u8nf6wuGmlot3yJaOXcR7YFMeEy+c7
	 eHvvofTeIMFBZMf8GpKog/2XYrAb2yJynMoeqXZbr5+e9yx/zqf3azQJ5baLgQheDbtLr
	 YzSbdlOhRO1eMXgeimkOwsfYPfRPh2vXZ2BnnkDxrEvP3RP9mr5JLlMESfakdXPowRMa2
	 36csoqcWHyx8rLwWJvaxHpqEeMQyXU1a464mB/Ds06mBeZCND6fsUxzjD4qXFerScLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=HFfZwtZx9ehvSj8ZEvxlZ0KOHfpbjYq3qCIo8yLvh95qztFG48/i4lAqMKgaeIKRbrAj
	 CKloMD9nxQ9doVOdZdOXbEALm4DpiRhYA7AkdrOzjOU9w29DD2Af7m7iSAfWeTZPcxB+j
	 77ncYgj6My658+p3PhEnxvXA28KFSsnqfPil7iCi0qOIeyXwSyGpvzq6wKUQOHiDtj07g
	 dZzbUsQEBOzHhrGtvvfmxn+4EI42Y72YM/HFNfp79+eJm8l5pDTmhjezG08eF2339y4qE
	 4LLqrgXpaadozW8k1bElkgS1z1PT8bgCFPCyAA4OsCGOe+S24Vyfoqde1D8VQHj0jlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23962606A338
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23962606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so852915e9.2
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=emlG0/zlSklXIDQET4UHyd99snZo4ThXMKSkqnylwpyL0MkHj/4Q7Lfdw3fBhmrrUM
         i2Uwvn5hgIQIIBZK2cmekQjNPo5eywz1asQHNqWJp+NwIuMKbK95hNoOtxUAkeW6LcOJ
         dL8VQ8/welFIixot8QQm2DeBddZX3lTCZunxwCrSODzMZ9KwVToGj+KtZOS8vMUlG7Vp
         P7l18KxqnKxdy6nhy9R9H10Up3AWWegGQb1+/NoDYDq/AHHnEBvm/ENszfXasxGSkLzu
         gJVgMIMlWstbAPJEeIt47EN4YAVWlUZzdnfMbQdmE9R63z5n7m12sNm4zCuO6prKbiqI
         Hp2w==
X-Forwarded-Encrypted: i=1; AL+hErGYk0GIsyqtmhXbD/OwaI4dxTxkXOGTF2utDEdHqyPDt07PbkDoqN3bBjpBuoo4mVRaDSRamZ0wsGSKGiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPW5YmTAkwPaPhqjQeKoRDo3ZpuXT5Trd+YktPvjSO90+YClJK
	zNZ+3hKE/ZMc78LYt08f1vtnKtxKAYxVsfIg0vcUIhN5UxtAVeGWI9BQ
X-Gm-Gg: AZFdTZddVQz78IgBg1zaKPn1QHrIwj7C+x2res2vOBW4VbNxaSziyZBfBNd+hTzVr+V
	f9+i8FgLSGBw4SzMgPeye6rbcqUI6g1Qd6G3cV+hO1iQfCnYN2SUDYGBcN1fTagdoHVaQq9xESD
	BcWeYbrjCLiLZktCr5MIPQiHgCUUzUlksy78aHLP5AR4aWlcDveVyGRigb6tnaolSFwLRrttrzQ
	SxN/MKosOAaeMDrb8VYG3h1PyoVY/qqabV2QuhS0IpYaIoCldt+WyzCUwcRZP1gaXBbmrgKPERb
	4iPmotIpllnpSUNl3yw5cKHljQ8BU83kNpexbfLROPxf0m6Mt7wQa+row2DSOAGSqmAejdiK+uR
	/z9XTpmhPaBIkzaWtVFODGD3fxC06tqOHbAqSWRT/d/CYKkRxLLmWMTDlQ/mFzcVzaZXiBG/WD4
	u1GZVF7XvbVBNZ+QPeYxApVTV+Lp/AvCrzUw1Seo+AlmYgQsN/HCXo5i+fh2u9sSUuputBxqlbC
	CbRNzlR7w7f5OsHKZeF1zq4J+Pv46uvU381pSEmzmvdohwnZzzmN5hHZzV2Lvvi75BUtTL3QgRQ
	ci2E1nJ9uQF4F7WJ4wAQiXMEHxK9uHw+sfZbfDzk/tPl2tEgvX+MBRWF3eYMQ2ZGz359LE9ZkUa
	i1YcYE6XXXz+JH+uJkdyGVV/qzT5DM10O6DQ=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
