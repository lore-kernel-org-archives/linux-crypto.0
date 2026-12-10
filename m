Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912488;
	b=w8eGQGPLa4ZW2JwrJ416Dg9GXwTlVY2Oj1yZ99Bb673Qs2yhDwQa6Qa78DR9VsgthlqE
	 VF6q1pZT2X8gEd6nB1mzb0IA/eyOP5vKAMsh/dTqFrt1700xcNW+s1mKvtDFoP/53xSuZ
	 O6ktQg3OpCfPyHaMmjGBnM2XycfM9aiEEIGj7XyZkAGtJZwzDbY1ICguhtorUfktdJeo5
	 maNNl3raXNYNaS5fzbMFa57u1jenN8UHqEcyfp3JELV8kuaXkD3mxthzf3juvuIX1M0AJ
	 oUtcmjjo2uwJLOt+cePuVUj85u3aZMuFLrQ0l8yzXSKFuNJ7AmtFsajDs3C2Ux/sASw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
	b=DkU6yaNo/upTmtu4oBj4DvU3Vxo2iu6rusi+L4PxuCQc205/FCRxF8aO+SQewFX0fuhL
	 TjFvtlmZ/iKqvFtdqUhSSTdDTx7NhxrLI0ayLFINC3VxU8Zc5bvpmcfBiTULuxrBjuHob
	 F9No8Cjjk3sew5DmJDfcDm46ksZMswBi6iLsuysz+hgAwWhBfxp0xusDdDWdA5WLzsGoz
	 vISFlb/DfYc5k2DCBMDHtVicecuTIs+Ez4zKwKZjrlYmFb+WN8iuWUHnP1u344D7oCiLk
	 wcnUIyqaUeLmiUQYybUekQ9UaIVlBWI0lX2ve6khB0NvqNRJII0Xy6HgOoZ6T+XLnWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB210606A327
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB210606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19221335e9.1
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=CT3F78KUN7w54BC1FkFOL9rNrRflEsce3f1t6ZkkNkLdUM60MEpm5+0YNMSt4rxqX/
         CDVW5QxysHhdHf4YVAIO3382u7LxzrUO04TU7UQ2D7VBg7CvQUVpExYwyFzlOqom9Wdl
         /hWws1z8+xuK4wMJ/UdgPMM1Y03SK6FWW62ARf7XzOxzuvdHGkPB6KL0NrVe3uq8QJV+
         2oZ8R9p+ziRhDGcHHMrUubbbfnktoJDLxPzHL3QKJ72uvNc/+Mz4D92q3hB3ZaqzEJeA
         0d+kxLZJOSS4WXGE1WCOC2Gr7/Mv4epaLXhr3ile8xSUaQQ61aeJbeCgGnXy6MHfR+RZ
         u5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=IKdLO6U5H1uI50sMhuNzMdUGuJM0DozRtjiF8GBwSvlW+KfrFWjwptqNwYPAbkEyEP
         YUuh1Z8FRAsEgIj26A4Rzy5TEmCNTFfdt0g1SVGTNaCY2jfCTMFrgRi/5QkmrmzWmdZz
         fH3D3etHtcKrqPbpKDgJHUgKhazmyebQ8eKolMuHLGf70dS9WoqPLNzxPbsVMVV+Tz7O
         kh3D2UPrwfUwmeuIVRozbYfRM3VgqPgmwUb08E/aPALS8u49UYOudRktRGa2KZSS5KhM
         Cpf4TchfY9lo+agTt/nRF8tIIzwzAYrXcV4kkUpzY5KiWktmZw3z6IMN+PNEKSr/X669
         KSCw==
X-Forwarded-Encrypted: i=1; AL+hErHKKhjqPOxWs0ZAfplZiNdg1qKae2yBM6zQwpmAyKoZ83Kfe3MyCkKqSrRRSM/GaTGCaFb/xcsyWI8zY2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s13tg1shKfp9y5rdEXl9jjDKkxzZFd1vFjkKCBDX3rP9bdRKG
	H1sXmS1nUaTRPk9dAGtlQnyeapHu68q4k+yo5NOrcQN39Z+32XX1rQgV
X-Gm-Gg: AZFdTZctGehtORzETBJoppXPN6rqSef6DHmeWMEh99ogPZRzoWZDpJuFaUkPeqj2EMj
	HdX9NrCeF0eFag7SsLrjoogxRQ7LzIcbjJoC22YuUBHTYEK8WeId/DdG/jHssqH7gAtqiPTHyZA
	s3SDM+24+dExLd7Zo1hpFxOjW/LFS7pIEDjPeSbevV/ruLuM3xTLJW89oGp21iNzDoV5JkJnWgP
	muPx2ipaIbcYycMqgQFZGlvUiqqbOsXsKib8ifg5V1EZ6yyq1qbUoMEbixlzl4sOCH77SpzWVoK
	XbYp6rt4zzcQ8MxFbCwuVV9LZaC9LIdFUG7gqC+fbV6IxWUxpk1LwcvInXwYGu8xSCz3otNp0J0
	/u1urtumUUbt/pSnzxIYJGHWSk9x8cth86RslpMV/fDJ5NT3xH9ct5jQUNPLgLki7JF5U0Z9xSH
	whH+KqQ78R33UXib3oyg+iJdEPIADU4oWAhTkcoYzE8SIH3YgdTnh6X5liD1h+CnZVtGCkow4gB
	2yEb6fhSTOu1YpuoOHsW3kV0x8gzh4+M9T+3tpJp0qZy7MnVkT5fg/WtjoSCFbmMXrmjXhbFPPy
	nYRHhYYzpUA2v+Tn+M/dLugNSdHPAb2ZRJZ/CHPeOVgoXU803f/ft6zt5yBbZgRC+dqsKa3BTyx
	l
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1

