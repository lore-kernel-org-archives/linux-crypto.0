Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596796;
	b=4m2JNPM2GlVtPocgKRlSJ6WkM+F0VbIgcvA15vO34dNgyYXkCrRj0/cOOffUGXx2kHv2
	 9SJnvu+hjLJ9ydklOII/qk/QdtdeeK5NyaRBGn/CnC0KH8MM8P8m6oNvgVmmsGqKT/dij
	 3jpC8VElqw3euH2HvAbiYq7lUDilSZOtsklVBfZeKmssax3zV3KZvQZkWnbsDHnY8FX+u
	 VoLxKB0veDDv5ze2vXGVjg39NetTUSObaHY71TPEjhJEkdvyiHKOE5I6CTIvuOIBPmEs1
	 YXvoy33KJLrS3zvzYD98J/XE88C7PVcFfRu/bBwSgEgyMEtaTJLZS/qwvUDGAQF7jrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596796;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=LpLcWmbQBgltVZCGjfFujNP8bFP6gVtJEpbAlBVYVmc=;
	b=QZDcZ0ERTOLk8O+FZW45EGJ+AHdDCddPX+GGt12N6yFA/I8B7oG7pTnODDJxNb5IlM89
	 aqYP+8j4/5QqcLRIBU/zKJU3gEIS+jao4JzqPdCLAoVfeAViOTtW1kiU4ikuHM3DJRrrX
	 1Ezg4qb81MQe20zvv1tE8FMeh8QccCLfnLXE/NDahinh1TbicD38sygV7UzkA5Cr/TO3x
	 LDYZ8X6cHFy4U2vBNDqUFoR36fzukG8V5DMqYkX5h6y2Z/CO523HCNujmIuy2gg274i3a
	 lOb/dpvS1RSr+HHSch4UNW5dAKRXNbsWvSqoUHCXL+dU13Vm3s6gC73oOlvd/0IB8vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=SC+Fa79J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0F0606BF1F;
	Fri, 18 Dec 2026 12:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0F0606BF1F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=SC+Fa79J
ARC-Seal: i=1; a=rsa-sha256; t=1797596730; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=UPBm4IbFoY+7vbu8hXKkbCa8dGDCCi35DkPY9PzpTiyC7mzZ/0RdAWaMefuHvGrNqS2zo7kct4FNxofDpSd5CZ8chnvRZq6uc5h+6HY4w9AWUbWnylbmDnXOtzHVEcDC9f8+Qnn5Nd8AW8xNBEXzRSubpWR8OM+THEgf7++WTlc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596730; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LpLcWmbQBgltVZCGjfFujNP8bFP6gVtJEpbAlBVYVmc=; 
	b=RaIRGMFG7WZmUM2DxsXGgyenlEJO+bMCMiRavtR7CkvtcNmnUupBHvFMQwL75fGDqjCAz3Ue3XUASQMYsIVBCeKBhxAnbQAEARWyjfau5HXL6cs76ydepSARGyzR/gm7lKBWnCwcYmOYO2bRevqx99P5Z5DdPmguxUCdu4pdmsQ=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=SC+Fa79JQn2C1WJ9Yamc8uJvLySwEp6GNSTIE4Kc2GjhYxN2fvO1qRK8p5GKbt92P8TJkgMKJQrmKmQwQwzu7db+ICLaDt/SJJ7ABxuCdJLqnEWx/DwO2kGpT+gaRQNacqpsCxQlchQ9g4mzw/OF3pbZi8RXNMRQNjn7V/+2L5o=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=LpLcWmbQBgltVZCGjfFujNP8bFP6gVtJEpbAlBVYVmc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596729306767.0381524944336;
	Fri, 18 Dec 2026 17:55:29 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:06 +0000
Subject: [PATCH v3 09/23] dt-bindings: thermal: qcom-tsens: document the
 Camano Temperature Sensor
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-9-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Temperature Sensor (TSENS) on the Camano SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..35e2fb8eff73 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -55,6 +55,7 @@ properties:
       - description: v2 of TSENS
         items:
           - enum:
+              - qcom,camano-tsens
               - qcom,eliza-tsens
               - qcom,glymur-tsens
               - qcom,halliday-tsens

-- 
2.56.1

