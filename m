Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912502;
	b=qw2PV9ipYpvSvexyvhJ2usNCoA7QEKFkgR/5b1mQNVAHMmGnkZDFu2HxbWwcOJgymhEB
	 hwf0ku2PwFeSlgDJ5y8AVhDQk+ZrlTSLe/rJ1kmI1TOWXlZvSVcHiJ4QDRbu4MmbtYjyu
	 6Y4mITQTAVCHKwbFmyIADIJoivuu5XyYPr28AC+HaGguiquPNz/8UQBqnYQYMMlK0UrmE
	 SXVXBbGExptDVPPUiwDvMTzoza1JP4JxDMIzcPvEcvVjUqu0gsdH5nSqwYTh3JT/7iUrg
	 K3gKY6SY8UEG+0JoVknSoqIWaGH9UZgRirgKohrr8+hsSh1tucJn2v7fjgiloPDi4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
	b=RRWnboZQ27BB9y91ookFu478issPlmxfQ3HdxUxArrlAY4hPaNt2wj44dwL2WtqaLJVO
	 vMjpnb+2YlD+F44ZBAP59A7+g4OgXGPZSrxcJqucMrdiS6CJu5fHuLTEojsDty7+YZc8g
	 Il+yu4qGLMObNpaSXVrdgoOpSQIaYW0uPh4AydmuED09l6JbOoxjoqM2iXEEGs2Daf/UD
	 ZCBk/o1drdlpmSBcUvFJ7iPyitmvJeAnWrYN/yNe4ibEoUsvuGd7+FjzTUHReiJBvBubG
	 yCwRpkA5I4Wmb5cgT5tqLEJkBdxba3yD+CIN6Whz68nZvO0pImGOqFlI4wlPJAoBD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1LK4laD;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E37606A698
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E37606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1LK4laD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7065135e9.3
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912500; x=1797517300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=H1LK4laDic13/Ogt9MwApo/ev3oEAFqqeBG9hBUn7PZFveofpRwcYSgqGDRiW4aJEP
         /qdi15xvhKRDZvGO0g9ABIBigoV7bh5Z/aFTSF2JCn7PiCJd/IsE/+eK5Q3TY36qypKr
         mzjM3HnIR/Q1AFAiBD0ZSGSSSZqJVXQ4FF9TrWcVM/843O/+RE511oLwcy/5T+RmLIL3
         Y1EEz5RtffrLrYth44Ho67LB4SQ7M/YJu/ctzSTus5skYRPIFjPiwH1uBt6Z6oHTP94F
         vfT0zfHj14F85Ad1t4kjTtH7YSGKcDSJ09PSWrmQPVtJRN4s3p3jnNoMbcfIoUGmxz/G
         NnYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912500; x=1797517300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=GmHLFKSJOCB6paXRJbK+LR+eEU7ZgAR7bgL9F5fpSJphCK/YWfA58tH7bN/U/zBAeD
         NUWIoqT5piNc8gK8h6kfER8mSv3J0BGWIq1q4ldzpilOUd6PFTLlCWyluyAwskTDiPgP
         EqQ+OFLOKJSfp/xkq5CsAdzkiM1+pur8KFw93nLd9/ZlNM3kkbW9ef6/n16ypLv+LLom
         WL7VqH1LUrr9aBmFtGDhtQ4ZTZg7tqbVCIPJw0iblDMhgN0HKsQfFUERpUzZFVeIOJrj
         ksrLLvrB7rjzz+7Gev6q1fbx2761uIeYbH8KYEK0Unu8kiHOIE1UEFGriTg09sWkeoLL
         2xZQ==
X-Forwarded-Encrypted: i=1; AL+hErGVkqig6ARTpnKX5mgy74ebEDaLey2ICSC5S4ma2uPsnNk7EfmIm/7BMWSvbB8vF1i2wIGF7oIEaY0r1rQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IUBDgrvjQVJSA3TQCAx7L5I36OFVGCeohXZiehLzaPiOovWxF
	Uwrkh2CUm1tduP+FWpSSGZq4/Gir4u7eVUkh8qa3xOk8vnP2qG69SDWt
X-Gm-Gg: AZFdTZfVElmA+EbhbC73EOCcVcmW1DdxrDJmtGmcyYQWPwrbs/+pQDdmViwKjBUzqvr
	avREJ/rOAWamcmrnHleZHIvgJVrIKAKhObB1nc+8mF4KZU7L4cBx/C820KWX8lZCA2FjK+noO1U
	4j0EvfkFwa2E9PRJDqM62jqdAtd/81c8UB+uUlozu1X8UCc2Hel7WsmedduuMYrRRRZXoWK1TTb
	n+8B54EZsJEYqrvXFd2t4ARgpIsBxJOp2huO6I3FFhO4N2wSUFYfadbDzE0fY0JoBXok34tY7W1
	O+jTrLXta7Wy93bwFykSdZsEfAcMh0LJlNdyRuXcoy8KYfbmSj5NORx65ilUV2pZ5upRi/Xx1PL
	qOeOMs5cxBHOpbzg6BBjX4ApW9V09LEKrOOfShsBJYuADIzONqEmtZ1duIatKRzCXQ8/Dh6MSHz
	gRmE1WkS8wxoxG0WOnnW19TGiPhQqK3CrOzInAY1Lru6Z8A3QkqTSAZFBK2vaOehW5fVyrXrKw6
	39lwKtDis3F50J5TaSTADKSWun5X2EkswUsOuh8QfiKeu+0PzEai99oaVqAs0zfNK9Pzj83Heb/
	q9RaXqVDShbu178FX3fy4G+Y0Kgg5rexd0KMO35e/hZhA7VEuXpsHadI7wBtvh0jt3waMrw8Cdk
	E
X-Received: by 2002:a05:600c:34cd:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc0ed594ebmr115869755e9.34.1796912500459;
        Thu, 10 Dec 2026 06:21:40 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:39 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:47 +0000
Subject: [PATCH v5 07/10] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261210-halliday-dts-v5-7-43cdd5b695dd@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=fD1g7ijZwrRNPbW3Zn2XSZeoY07Chjvf/XUSuD18GGI=;
 b=pVUOt4bAdgaS/yQwCVUGHj6IRh9nPk7LnTKxTRrX/nNyJrJEYTHI4o5bJcbkcHL1lHyqK48NF
 X15R9sZS9kvCF+bbRJFgr0MsTsTq9Mp591QRgtaE4f/xXrHCHYWDU9E
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..3bc66dff8c27 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.56.1

