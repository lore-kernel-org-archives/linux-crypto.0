Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912492;
	b=2B3WNI7AYEhGk24laq4jhZObtai/lS/7bHJOud4EksiqnQmU16g9q1X76n62URSXKx1S
	 8O9jmScs/0Q6SfL7najnEz0sJ7vnIsi2AMw8A/cQVj/h58O7zO053S4CxbL1o608pUkVn
	 qV0XieJvlL1fjqPz9KDGq2MtnzsR+JJzSszupoHlANw2ekJh/kyrVPCG2TTEnFqt3xeQW
	 QFqeinYrpC5rv98H2KdtvF23W6u75zl9eWGYWjo+SpCbQ7iVZC9HDEGNAYUS6/IyDfwt/
	 y1ujDeWMTwIeMHTgJNc3k5rgh+xgkIVCF7MTUvSCZ2KruDlt7OBRDbQGfyELj32ovvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
	b=tBZyVLeFroU8GL5flX1B9Wbuhx6+myl6//VfHNzeVoxTfok6swrH5RUy9BxXFWp8Wsoy
	 Yc6QSY56lUOr90/jm0W6/HNyxHn1Kl3QmA3pZec4Jy99iWc0uWwcMuT9qLIMKAgysJhJq
	 df/p4djsWZXrVCHwVS05W5OezYbFQUewkGmvDd9pU/1rG+swCjVrMY+yu8HHc00RnFfQb
	 HPqXGuugUWH2MXnbXYW79qzfe8JNinbwvCjIDTeBTFiDKHxcDo5n0CgiE6hdnP8SDusDv
	 MIqLVxj303Sm28W5nEEBCwkQXuaJnac9aJ6DzCSEjz3+VHC7ICU/C4RgsQYtp/bs82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17D1606A6A8
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17D1606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1259355f8f.1
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=ujUDTfA69pdC0wCqswyi4PrsZ3dXV6jb3r40eiyDbeYQcAiRyeYaj95Vt4fv9sBdb+
         mZ5OT/LL2ZWcQ+5r8oUzys3AJu4R0erKyjRbdk7BLh9xFn0qzI5AsOSdLLGLJ1i4FL0h
         aiCVFUJOb8oAkRPhIs0Zve+/NcwBRqZfdjHM0y2DpsRdcODzLdG+VyKndUFCfZwOCBms
         tNO8sNRV/C5sZAKV6Rsc5u3JMTVLvryMpjRty4jCSPiEQrmViqK0Os3JY/QUd440vgrE
         bfC0A8AnJvSrP6H5UKOYTcWS5uL9lW2yR6em42eBgEgqsO4jaw5nxx0VDqmz1MVzila5
         Df7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=hkZBIP9RLE8jVktIiNUESq1DAkCgiPK9thEg1LBUxfnEk3ifa8/1ELBIG16GPqA7Ef
         qK+9AqUvVSRTLnHTmXEVtiqQWZjiy41CIIL2Mf1l/7gOU3GmrtAfLy4YU2kO8yVlyL3J
         RIlD4t8gTXIT2+whnVj4wITtNAKGpfEwMlZLVRcBxtclXCC3rVW7fTUAFNHOEk+EOvgw
         E1XDxH0GrZjq6je1j5U8MwklAV582EOtwxzOo5XPAbjagP9+M0yov6skr5lCFdBemG9v
         VPRdlpQuVZVlA6yRVWYGtblI5tzUvGIfvBRmGf8OLFx0N+/4FRrBWDGTD7yXGl+ad+z8
         DA9w==
X-Forwarded-Encrypted: i=1; AL+hErEKLrGiJfdTZV6O7cPJ8Pq76gpM9m2eVHc53nOD0W9Z4GWFOjH5VjfPyDCjPnyqmSdiYptgvffT86x8y6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u2k1ZWZHIBnGv8JqZDFvLks19OnJaHusYmNTwBjBJAu0WR584
	M/YK+8LO03u4NZaTlXoop9iPpYQRI73KxpZw3oqWQg/6Hra6Z/vxVeXi
X-Gm-Gg: AZFdTZe7hZngcIByoWe9f4OiR+5KmHgz7SMF4GcXpRSu8CkzXSXuKz/z2JbbhNGYiXl
	ZnSEZ2agJ38caO5Z2EM+mmbX+JhfxmWHoJxxPmnVXaYudIE+BsZk3RlFpSqAtom+t/LOIx1g5Tq
	HqRJw7i0pKmLWkB1xuko7qxYShhGzk/S9ExQPKCesBR4B9nMSAtan+0RYcv9rywyoWgS8dofHLn
	jrj5o2PGMS/Ozmx/sDBzrkYaaaSOpWugRfVvxMj1X4t1EUrChxFINTPgkhp7SXqdPoxBnH+x4fH
	W0hj/8Rg7Mn2A1RZE4d8lh1fDMWYLdFwSF0sdhdE0v0xsnXRcTJOHtbo7J3SokhDVcS4kbWd/Oe
	HQvvX3WQN+kYIq2mVm4fxen7dK24aMUkIyHIqTc/g++GVstziZTUuic0K7OOVB7hEsxattQQMqK
	I5uSF0KX6XtddhsgwDlhD8YrqV1LWGeJa0CcGiYklJqmixn/ZXNyUXGRGfiSCAy5cY/wiueKL6y
	Y6eALj132QU5YdcfqfV+qPlsF6DJrCam7ffCNTzMXadBcrxb+aXiKYHXByoiM+wnTFv5/FpgD03
	bkOLBlQtlZw9fo9ml8zc2vca2EtzKafgDFF1jvTio6IgTVJ5rSBPuWzk5WfzXIjNhmfRMWfTlsX
	Q
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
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
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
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
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1

