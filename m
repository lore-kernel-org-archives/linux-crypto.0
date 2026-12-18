Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596820;
	b=X3WttB8ZHk19A5xcW9yRT59GJeuDv/yhVUFmh7WHx5Ao+C5bPs4IrxG3+xU3c8hzM93t
	 WrSxaNHyKd5GXp6f9ORty9Ri4cvJcAZ9iOQB9XIPXf60aFsq4deu0xxQeLIyWzMfeDH+z
	 k3kzxKWoEduFrU5GIjjNgrnJSXvd6l4DC4DfQT0hidV4ivJTIvzY08a6WP/cgpixjQ6gK
	 MeuJ8gKEjp2xNCCM1GGRbnK0FzHm0eMoFjjI/+yh2LnEGoq8pKR+XLAmJh3beDb8CQ3pL
	 kP7UlxYXBqU6/Q2bMYVOpddBuvZ5czapueaSZs+KUUMsbOGnzkEnaaD2vvGOOzeN/nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596820;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=nAXnEWLqD9xIiAWkFvqvlIDugsTazz0Llj8/TOth5vI=;
	b=rG09/5Nmp7f9JAz8tQSeSBz3QKtt7C7ocyLYvj816ezpW01KicZE3GcgkiQLVihgMVNx
	 PydEqzL6XhcNx8VNmKQUILqV5I1cUbI4/sZCoq/M8hVlbiWy/VAFPWey2lovHHAdkhq4N
	 XZt4TntFedwudRAUT1IFfti4mSO9CZupSzQGjSJLijYHCCKr8l1SGQzRplRJxD7KJtE5B
	 OP4MfpcuNH50tDvFCCnnOo0tfPsurw/cnmcnSe54Zic373RXvjrKgq4gNDdjRUiCv1d3p
	 0u4o8PvfKBKVA8L31EPfcT9c44Deo1c8CL1eEBJC8PiSaEQLh33UyA1woPkO0hfSVyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="eSvWzq/r";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC98606C96D;
	Fri, 18 Dec 2026 12:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC98606C96D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=eSvWzq/r
ARC-Seal: i=1; a=rsa-sha256; t=1797596752; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=V7/dqGGImPApt2OywmO+krKAyqcK2LBNDXnQ3ljskkXHPtmJqQVqZgkrIFFa1Wk3j4n/xo32reYPfWdxVLtWqFcy5K8BNjb5Kcyf0WuJsdcyFxHduJFQkVSW1yeQP2kgf+VuqwqLyoEQKcyQF92KmBb7I0w8AL+fSiMecb54jxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596752; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nAXnEWLqD9xIiAWkFvqvlIDugsTazz0Llj8/TOth5vI=; 
	b=YjiCLtH9muj7tm6lDiyrks/HiVqqTEY4Qp1GnWp4weaqYQWYnDUfp33pGmU5ZWehzCVkLWIkQzqjnDuqYKq4RBVi0J2VmSjk1DPrqJz8RtWdK0GEPK7kBlnfnrEqdknQfrtsIhu3t/FJIAHhXJ9uXYn5y6iDc9qwJ6pQsALdrgE=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=eSvWzq/rdulVCxj/pm+kqDkcSKnchCB/SAgHI4GdCEsft8oETRsRtEkeAVUSDj+JTNFixalaFwViktffX6StV+kq/GcC+tZULyt3Whk3Wuk5O6nfaeAbZ9u5Gkh+l0WMxrb00TdXeg2fspMLL1XBH54ety7rstHNXddJN1xdf0k=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=nAXnEWLqD9xIiAWkFvqvlIDugsTazz0Llj8/TOth5vI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596749572200.39683146365041;
	Fri, 18 Dec 2026 17:55:49 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:18 +0000
Subject: [PATCH v3 21/23] dt-bindings: arm: qcom: Add Camano and the
 OnePlus Nord CE 4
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-21-33971f121835@inferno0230.in>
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

Document the Camano-based OnePlus Nord CE 4 smartphone, and add camano
to the SoC naming convention schema.

Nord CE 4 is the marketing name; benz is the codename OnePlus uses for
the device in its sources, so use that in the compatible, as other
OnePlus boards do (oneplus,enchilada for the OnePlus 6, oneplus,billie2
for the Nord N100).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 5 +++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..3ed34a33fbb9 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(camano|eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(camano|eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..14da356d7dfb 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -74,6 +74,11 @@ properties:
           - const: qcom,apq8096sg
           - const: qcom,apq8096
 
+      - items:
+          - enum:
+              - oneplus,benz
+          - const: qcom,camano
+
       - items:
           - const: qcom,eliza-cqs-evk-emmc
           - const: qcom,eliza-cqs-evk

-- 
2.56.1

