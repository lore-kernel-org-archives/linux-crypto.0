Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911973;
	b=ScnsCrGrB8tiRkdu9v5jDVGlHIUIPmGLIDfwXwZ/JhTVDtyfkGZwkXIx3iopQ8hEMBCM
	 ACbr8HDK+1zgGUt2jKDuvD4Ip2EC3uweyW+q/DfCd9OfKHxHgfhUkCCwQ+uvwe+8eMWs5
	 plvQKGv8bS55FmgM/iPADYynGORck4G8PvYhg+eiaNz9zlPV1fl5V/rJ/i1rOfTNJmIGx
	 Xkx3T61PZM+0bNW7mni1r48eNRauTkGrD9+UpoRTzOuY7MmWpVL6QqtuiKmp8moAEO3p9
	 Ie4PmzS97HupeKvPIF6d5+IJaHCEkZduVkmZnnDsRTGPLnDMYys7EIJ8EfvMnl7zkZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911973;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=8t5LrjTiVNnUOhhTTayd9vBuiY7c2nSpaU8yHw5PklY=;
	b=CgQA2dOL4GQyViFONePJsAeR088DrU/f8SRcfxI335u+2/EAlWIH+ZGwT5WzmpVZhM4q
	 +OKen98iqB0TdZ+gzJ5oNf4dm+gz7XOCBAd+SPLDwb2cHQEyQ/WOdS3mZAxOmbCfHF09R
	 vkoWiOQmav37Lp7K31HUa3XvzLeYVAveYJ6IIj4x3BnDJye3k9g16APE6ZKBaQypaGGdt
	 sCoPYa8Y26DSWuKYulO3+yOo3QQjc2jLyDW+kmeuCTTUS5h9Q2VTZb5oW6/g/rCWWnWZK
	 MI77r1TFtLed0BJ+WCKiGJZlbSr6TNbQ/RtrwbnKCmBpXX15WjlSpm6jz/oV+nnsCRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HgU0idpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C81606A333;
	Tue, 22 Dec 2026 03:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C81606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HgU0idpd
ARC-Seal: i=1; a=rsa-sha256; t=1797911905; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=BHSRI6GF/jTsrUKfrvjl5mg8bGv9DL/YvJogD09l3wN+EaAKwrfEsBDtbJyXzKOW79IQ9N50GMxH39bqSkxIykxdkP4Hr7wlrEh7KdCd0JJD8sBo1Gt4ZRvoMySoETEmxLhye8y/KhUOalepT9SHkQRDur1eY/mLkKuq3YejDP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911905; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8t5LrjTiVNnUOhhTTayd9vBuiY7c2nSpaU8yHw5PklY=; 
	b=UQjmohUgnOB8mym3SlwxMnHMJ8I2WaOrTvpotXKmo+lN6o+kdaLQVuvyJU3WZu1V8u4GUTquUGzgSXIgtL+ftrg9q2oEv2Od/vVJVHNaTbyN4KCZtC5unanOgzhK/xRjVFlqYuBfU9lYAQOLvN2FhCdvH/q9/B26iPpxHNBfX2w=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=HgU0idpd/SiK6N1qnOfMtdvlf7HSAhyoyb/9xx/6Cc3EpetaYQ0fRrRfYpd5wvn3W+rXRWHq1PrL9iLzn2F78tnx/edB31vhEvsFh57BpzYDbAdzqS+C3b8FUiyQ+cC4GHPsCUuzBCLAwo3GDTlPlGt0XwBKayfmzGkhfROrU3A=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=8t5LrjTiVNnUOhhTTayd9vBuiY7c2nSpaU8yHw5PklY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911903967959.921592326386;
	Tue, 22 Dec 2026 09:28:23 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:04 +0000
Subject: [PATCH v4 04/21] dt-bindings: phy: qcom,snps-eusb2-phy: Document
 the Camano eUSB2 PHY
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-4-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Synopsys eUSB2 PHY on the Camano SoC. It is fully
compatible with the one on SM8550: it takes the same clock, supplies and
reset, so use the SM8550 compatible as fallback, as Milos and Eliza do.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
index 931cd0e7d297..62dcf7ff871b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - qcom,camano-snps-eusb2-phy
               - qcom,eliza-snps-eusb2-phy
               - qcom,milos-snps-eusb2-phy
               - qcom,nord-snps-eusb2-phy

-- 
2.56.1

