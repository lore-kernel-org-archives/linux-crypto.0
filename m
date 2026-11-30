Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046403;
	b=cY3m8ceVFR8iyhQZqJXLf/1dNVKuDYEVG+fUeL76FPWTM1q60xhZlUB1xDa5gboVvE90
	 jDoQ71nvZxWLZIS2UNWgPgfLJj2VbqocfCb8YqHh7CSLDW95DyOBWNykOIcMd7SyjL8Qj
	 9xwGFCf3kpNFoht8dhvm7FsKZD8ucUmpEjQCN1FF+cMIieDeN99gm7AwzG/AFWIbNY4Vg
	 InyMaGhjiqo1HOhQs3G1lT77Na7EIzM6yDd7PlHlSYwZ1DmsRiX8ANE6PlKSi0YzJjIcc
	 ja7zb7gJdDgPFulUvJaP+Bp1KhU1NgmJpsFvL4lA7NIQB8rdX6BMdUQIIXjSywAz2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
	b=LKMjJ2+FQzwMgxKHQ+gqka9A5Z+AigLhkB1uhKqJIkVS/HQC5U+qwduTdjOwzxQsi5Wo
	 MK+6aINz3zXPMqU9ypp0ZqXTu1Bl3IanXBpcet5e5kJYMZUH3oZfG1CueVd+DayWgk9Wa
	 8dyskjqxddVPkf1ikf9aqtAf8f12HRqbFWEa4YYjRDEEem1ha4iPrG6IivV/XzTHrivGD
	 2LATYXlvm9J+qTa5Eh5cgOvupL63SKldKv6bu3+TIy/oyO/+TVUJXNiLzAGwE+OurcHrk
	 5eCuGaOFrEtyDguOhrnGNtJILx9EBXlCM/A9I0xtmipmoj60CObBtPIosVWGGs3BEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz4SDoM6;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB22D606A32F
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB22D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz4SDoM6
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so376383f8f.1
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046401; x=1796651201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=lz4SDoM6TAZPemjof6PfvgzSM1pMNaKQVvesoh5c19H8Ak1LwofwHmv52HypPthC5L
         qt6a/uiPcT86jOY8Zs64CBzyfVI7IISrOeZU8WdoyrtkRDPvsSCyXeFBmq6ZC15oV/AA
         4gtdGNHlkAr3C6mu1+3wwyVBTMztnMxyXmV9e4Xu+nLeohzge8NK5zkfGsrko8iOepZp
         gWp739BzABdmHhMIp2ZeX31WOMKQyxI6XjwyTat54hahZ9FFvu+y5r4Loy9DUah5Dsl/
         o3a57lupAaIxP6JOYmVZNAc2zavHAmvlFVBBmJli2xxRclfBNtyGB9i2SE6yfDm1qZr6
         aGNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046401; x=1796651201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=EuKnWh4428JOBwo8LOkpzzsf86goXMHdF6a9LA3owWBTcfxyoy1mMUfQRNs9CQ2D9U
         Fy8Y2Gy6nL95Bzrkm2FAtJALoeQdaP3AawXSN8j2UdCr4FL1zYFqHxSA7+3CkCQhsc/k
         boruYQFkXBr/FXeMtsNhtetdtGdchDdi2exrqFQq5v1uIkwl4Ubn04ErVUA5oZIjriYI
         +mjNkR5djfsb8td0xSuZeRrcGNzqfNJhnVJHUjR7ggMcUKVTO8C8B4Kra9JIxLdfd2au
         R3KoFxYn5HrOtrozEGDHSazZ1rjFQpG8cX0ojPyKr7FpZKnsaDsdxInRXsgdIAsOO1u2
         6EPA==
X-Forwarded-Encrypted: i=1; AL+hErEB3l0+QkdDecTwYM+lTOXY6FD5CIYWAWXm9mstJh5qZjUNd9TmxLI79mxfG9xIGyr2V3jzr+r3q1pae54=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KXKSOyhI85UIFt9DwcenkVpuaG5HDEUhKQiCSR4a/lzzCG/Hk
	o+cdriF4z9kww/8IuZrzm2or8dv4fxjuUbLU8R+U9ZsboVJBz5r57Km0
X-Gm-Gg: AZFdTZcHxhIkBL64s7RRGKrVWJULIzwbu/npPYSv2rzTgZE4C61oFQTevPWUfrqMOA7
	pzgAR/hj9QfP6vtlMnhQ1Ma0f0Pyd1HqIjzc11CpWKzCOBRy2pYGQJqIw1dofwvmd+AjT/eIAKI
	/qqhWzQaAT6pGEZCM7jmwPTTnS77GYK70qeLIhww6QY3DVvxJXFg+ee4Rf+BMDX7BlcivK5QqCp
	X1fqXTkP7gB4YzhbbLt9MXm3V85VSj4jZsOWunHBW/7/XnxYDIgP6Gsy42A64K/HDcHm4DK/KMb
	wDFYExKB/so56LoFPQ5IzCNRfsTnKivOgZ0lHe+slObsREeAtqNQtVFnd0tuHOohZzAI1kiIf4a
	xgLC5PBvKYbXQia9KM3BfLpi+cksgovlucJEfHuspZvXLuGb+7HZGfz9OBRlB3ItECpv8hLBhSO
	NPYCF3P/13wfX6kuyUjaXpHQGzFfG6iJ3lL6JGv3/BCYDg51zkPd6/qigt30M8qkXri7SqIncLs
	8XZWOoDsRDZ9XcdYa4v8asLKdeIHOrFWdaTMt7ZO6YknHFmg0KK3yJ29X9UdQ2E+ZRTpXlRGm1G
	PoG9H8olc/fVRnc36FfWjZiw5UxOuN1e21GhZw==
X-Received: by 2002:a05:6000:2313:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4abb4d70071mr67707506f8f.39.1796046401129;
        Mon, 30 Nov 2026 05:46:41 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:40 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:18 +0000
Subject: [PATCH v4 04/12] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-4-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=vc+yCVm63yJiTEyLJCU/ghFkRJa2TidHkMEEWzw/3Gc=;
 b=gWwu75RZh5tSMl+LYVXf2TolDngGBrpAoHM/xsVJ48w29n5sjrD73YTwLIcKgcOqmjyH7MKQX
 QbDOtEB2EWbA0hESSqCpNj6Bc8a89ixeBkxzWBxGFhFJRa9aDL0kdOb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index 661759b25064..8ff1db4a1d79 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -22,6 +22,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.55.0

