Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596801;
	b=zS5U+Gn/WG30nvh736eTXw1grEiukG7t5icPXlGJ+NF/3xEtLp3DXiaNleFmsfCIgsvf
	 Wc+v7E8iHenmBg2BVZPaN7cPUDosZpjlcVsD1qJUJ7ybrnpsVeKtohZZ0NsejcnI7moOz
	 /W0n5g8Om+NGQ/75RZaM1gIDBKPApH7UF0zrZ9EpKz02Eq5Wjckhu6ygEkldQ05DQto2J
	 fUscWGHjIUS1S0R9zcopZRIIu5kkTco+K15J2cLw99uDsIu7BGUlCsaHmmlX1fD99Xjep
	 suyfycmr8ZDBs8Q5hCmZ8SZ//NRVzfMmRjjyJ8KJnWXKfasJzbqI1c8CzezR1Hlxe/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596801;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=U5obABOsFUjQIGtXLtlO6UEIf3Wf3N6B/jBLdin8L5c=;
	b=3lJY68zRy4dM/JhD16+UQD0Up4/YtONovZZa17g1RZ4P18FasbQG6OfiQkDsZgU6ESdC
	 VBy2m8fFQLJDviwQOL64v8FK1UjnN8O0OpmFNw0Vc4gHLDehhxhA+n+n/dlTrsBtX6pgW
	 t0N1bSw72t+4svFOQd1PHUHoQGNOWTeU307YfXIlWM6KGA/EXlpX4WbAtnjoKtDRjZY20
	 AVLG10GTdCm5JYhNKgMDNf+rr5MzEM4AQIvidR+VnOaDfxG8ohS41Q+wphyxsjIWFSv08
	 lVFM7/2tjn/e2OlO5Rvzau8ln4JDoUTWMOTirYQgrNRBI/CsEQEdKs16wGQFo4UOKaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=VR2lgNCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB6160759B6;
	Fri, 18 Dec 2026 12:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB6160759B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=VR2lgNCs
ARC-Seal: i=1; a=rsa-sha256; t=1797596740; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=SCjDPwXL+A/erxln/QVX+HuhbNmyjUT+jnG93kXQi1Ydm8VNtJYkKg9Icz7GcwftRW4t/JvzMU8+2jyDVHUpjUFTciYI1PEnohFBzsGrfLN68URfm6HFGqzglpujUvn8PDWpuL9fqFgWXRqry9rRlP0eaKsUxpDtGI47CwvBUp0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596740; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=U5obABOsFUjQIGtXLtlO6UEIf3Wf3N6B/jBLdin8L5c=; 
	b=DN5vXEBGWfPDPHY8vk9gxARhbROJf70VTIfEqtW0EyjvanKKe7p3rpVVtMtuibxi7QDaZyT8fKllIwetpkRWrMze9khs8U9ELWDSe8n2fgnGbUBNnhVR1XyZkaQHu0Jz6ByDiDrNd7ga/x5ksgT5mcYdE2dd/D15O1NctF5gy4s=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=VR2lgNCsY0vxTOYvhL4HaO2LU7aOfxOHJ0VoLsAmsOuf2lj2/ZCwya6YcqVKdxZKsTC+i1+trYKitegmKUkUeHYtCfs2MGW3sFlr1VnTT7HRG8a3TJF3UTi90PUZbNW+IELdYefsKQpaRN+CBoPK0V4lElKIOOVU2m6R6lV9EvY=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=U5obABOsFUjQIGtXLtlO6UEIf3Wf3N6B/jBLdin8L5c=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596737695523.5866840943004;
	Fri, 18 Dec 2026 17:55:37 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:11 +0000
Subject: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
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

Document the CPUFREQ Hardware on the Camano SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index a66f6110053c..d2a9c245a83c 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -36,6 +36,7 @@ properties:
       - description: v2 of CPUFREQ HW (EPSS)
         items:
           - enum:
+              - qcom,camano-cpufreq-epss
               - qcom,eliza-cpufreq-epss
               - qcom,halliday-cpufreq-epss
               - qcom,milos-cpufreq-epss
@@ -175,6 +176,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,camano-cpufreq-epss
               - qcom,milos-cpufreq-epss
               - qcom,qcs8300-cpufreq-epss
               - qcom,sc7280-cpufreq-epss

-- 
2.56.1

