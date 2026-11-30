Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046394;
	b=tBmI3aRepZYWjqcDxta7sBDSVpZ1r+ZAITqneWivtD5J0bbejOlEbGoTIrcsQPjDU7x8
	 2wwt6qR3e57E48Btn0KhNsrjzUtgTASkIM9zLwSEc3VXTf9+dxAKjB1ipN6gNCPe0ldnM
	 ebsthWRVmqwlwEdSX9yrl12pPsVGMqv2Dk5ooiSoOmAamNRUSYEjAbxHGL6OXnuFUHCDQ
	 4ESTcUNmSWpsV5aRrYpIk5MAOwGH7M4MCh1UsAjSghF+XjHWVKBa1+o16DacgAr/HXoqR
	 LBze1i1ntHGGgR0gr1PcVlDsVXWHm6LHSQY36U2xdFlen4bKXY1+vriX5UA8saN/NPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
	b=jLIc/NguEGaqyVm+7zgYQCg4OZ9Rm+l1w7Hlz9evZHSIILr0sdRcBnCqo8ExlYEZLaqF
	 0SsjWxbGl6dKeTkSycP+rQRz7HsoLXbA+btwdKsU6sASOmnQzlcPuna3PGiSIzZ+++umY
	 UENzppt5LfHeLwo0NnRE7J8Ay9rOAB83/2dNt1co8xeB+CAOs96WB9fb9y7sWk21Haott
	 gzXh3wj1DyG/4ipUQzDUVy+27HFUIWd49n6Rl0cgM49Ag1skc6awhyXcBmvsaf9D4u2Qm
	 R3RgCYDF8RXurFEq3vmtwV+sPYak7epX6VCweboY5NLt7VHdqS0IrCrDJC2vVSu4Rag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E30606A333
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E30606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8874751f8f.0
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046392; x=1796651192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=CkXwieL2zToU2w9ntxi7r19jOGgeuGQZOEHeYMBNki88MRBnJGl5onW0BLJE+CqPzL
         mMaBg6vcB96q1rxcqrsnBl7WYw9/UkWT0KD6Bsr4xHh27FX1oUsCA9CIh/mws+ZoIzWr
         qrEABDNGXU4eRtZ/thnuYRYpffkvkm8Llwad2vP4HEHW3Cb6j7jvkEa3uLlYo+itUqfZ
         lE5/Z7QXx8yoOVvxpcBjSQfq3yEh69sTPwl5mYi0T08OcJO6bSpIJZSX2ynXsH/+XJei
         R40O8JSfC2egCo0NnXaOh4G5iTHbyG0iYmW3ACeF/IZsA3jgeXVGo9gHVp6w67deZtxy
         LbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046392; x=1796651192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=EZXzJX8dQXCx42GOfWQhVgzz00By2FCkL0Muj7cu17om2qw/AzG5rtauSiAEcnhM6J
         shLs10aFnZfbBO1oZLOoav6EKjzYh7FR/RLCeUgvb1Iq+iY94ODYILEczfIndT7ULlNh
         u7jhZdBnkUG7E6R+9nD1L7W6cOKRpBeYAQFk/0m5BPYVNCc8bllt8RB0XHd/VT6pofY3
         rzcD0U1EQRglZcpp42p2iRyAvs9PfymqPHSzo7kVNDLezapT0EHGeoAGGWdDfTz/YN/5
         i7k////sk1nC2MTwdPmNXJ+E2x41CgHBb0LFGBvx1Qnvi3CLY8ZsXsjMLBL2r4BayD23
         f94g==
X-Forwarded-Encrypted: i=1; AL+hErEuTGeF41221vRk65xbErUY+zYhOay7fywxzpMPIZdTbi/OMEKGCAQhgySMOM/BCggVtjkW1XHjp2wTJk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Vj/brPhEJBydAhMMhAdX7ATTbCFMC2FvVU0xqCvbRfsEukpVp
	atf7fYzh5nQDAOzp6GFe6Oz40qPFG6PPO8ygxv59UgIYmvcU47fE2N2j
X-Gm-Gg: AZFdTZd8dBP7vYnnTMW20CyMZ8YfzOUwtME35HZh4STXcJ6wZbku9BliUchqxbWc4BP
	9T4yvdwt/bzobZDCtkfqILh1iObDKSVwbYRjhdQvZd03l2RF3qI6a+HqzApYUgz0/nN24vfP7Xz
	elEsDO9kVc6aLKJOkmXzsXRcnDxFvGOintQV+CELVrxQRdxKJPLXHx4YvbTi+g8i9A03n3mTXr3
	mMxhZyxlXfponPNn3YwzC/hUYw1pQc4E7zeLTazo49ZbflddV2KYLN7Wdwp47pAD4nUCYM0jBdn
	SUwPJNpsSLGR+gm4owc+04n4S+UiMor0xp/2sk55oRfVlhPABHwsDU478Ta4Ae0aB3pzizR9Ork
	55j+pCgLGmRsVFRcyOFGMO4PYEdkwpH2BCHAuOHSfiGxgIKJ5LmDnsum3qI2SYaQL0VnWGQWfiS
	mKtcY443n7ceOSP1zhmTLhKs2Dfy9gxX4tz2ptSKIvk92ELdyvXmmpzzMFQ/AxARa24QJQHo0Wp
	efh8VUeAcpwpN2tV9l+DVMmcHPWS9Gq523tlEYRcFmTNP6aP9SouY3CqtfKLtO+OSz/jPxkujsf
	7dBir/M7KG7Kh/aCVWgYHjPwRZ3J7QoxjOKA/g==
X-Received: by 2002:adf:e886:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4abb2dda339mr49983942f8f.37.1796046392237;
        Mon, 30 Nov 2026 05:46:32 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:16 +0000
Subject: [PATCH v4 02/12] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261130-halliday-dts-v4-2-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=48k8tRM2Ds8B2KdX/k6MNHyKgJdAqOSEc8lLmnEqak0=;
 b=EmHAEYk0tLIuRp1WX1kdJqjZVydT4dKf2RLVskIX1tOYogdvwrKF/yvtlyDYKR11gA4oxvCJI
 aZTabI/lkBbDBy6yvDkvEangKCHG6/6wsOA6I9vTVItDLXdhbZMw7A/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.55.0

