Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246508;
	b=m5wvaF5BmAFvU4VyfMZ7K5cvogWbXnNVT+awfLY07hK5Ay+bwdAcQhMt7S7OlmV/a3hY
	 ZMDI5UGDFmWyiu61Kb7E1PMSlhy2c3YU/oRKfK8o5ojmYYhJhSO0CtlDhsmxt8o/PYiM/
	 FMM1/h1y07x+NvCbAZ+vRn4QDENl40abUdK11eHQr1Chb52jj9Z6FYuWfI4apsLPZQqx2
	 Is4pjWXda3K+WZBFZRgTIQKlyiAGXPqmWX4Yc2r1ilMU3+6kMcODOWKY6aJrNiYeDe1Rd
	 26h6pTHc9nghVmb3iRzlldQnvmQBxfn3sv11syrP/51oJ6FYCY9A1ny29pMktfISNVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246508;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=StmYYscP0pXQvsPkEKWZ1ZPkflXF7hbdj7JQ5YrgJd0=;
	b=nB6+9Vtkxj7LmJgrMRR+DysEwPgiHkY4szDuAGLKNSjRhGyixsxjeFYf8DWBUr3XVadZ
	 nCkQrj0Mr3U3mlx6H2E2LHfAEG7F+xuMhf4mB7lKQYNgVuq9OQUZqXd5QamyU4U7i5Vjg
	 ck5cn9VyLGlT1/C1zhXvEbwL10zGj0+FLEeDfLZXV5cCF60aueAZO5T4abYsxy5Ftbjir
	 nLalqYeSubbEaIbukbr7BA3cYEBrcka3g2BWJTG3a51Hk8N+ctw9rh2knworNOV0QBc5Z
	 qmmPCT/ZYEWzG+DvMj9yLOsYhvxp/GoHz4a5gHs00u4oPMqd9xPL+EjOcDNf+DLj2fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=gGHRNOvw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A3060A2620;
	Mon, 14 Dec 2026 11:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A3060A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=gGHRNOvw
ARC-Seal: i=1; a=rsa-sha256; t=1797246413; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=DWLXhyl6tqb0ocwM9NjOgprDAWmtO7iZa4GRNixfPXF4NFtWqVcD9F4VaVMIpECt0SJeJ//Df0oD1XcZvHCBqHKmwPhjFBUDRQM1sIe9lb3vCbG64TmwsSK/BNlPLki9zyBQ9I0E/ZMcoRtizO+7QyE9b5FxdHc/e/Z9t2wzBQU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246413; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=StmYYscP0pXQvsPkEKWZ1ZPkflXF7hbdj7JQ5YrgJd0=; 
	b=VpPMtX+xXHsOl7/f2kLL8jFFC3sj42pZ0EDoAomiW4GDqKRc8FOastaFbW+ntEV15NvaDLpx6uL0BonQRQEI+oM1f+rJBT3WzL24BAC/HdiBGcpx51A0GW3ts4cvqptsY+kwOqtyq2x3wVsj7kARMYuqSmu30GcGoABKtZlgELU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=gGHRNOvwoOk3oexLb+orQRtv9ePRiz2tFaWUX10mXUqwUp4imjFrnImOIQvrAEZBmm5c6vUi7EwiRJxUIKka5uhM0p5yTOnWl1NSKhDU+ErQy3RqMQKwlQZtx7mQ8ivRna/AxU6+s76kO2u8RYQfjxqADWYXKxYlGIr0ClbkQFk=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=StmYYscP0pXQvsPkEKWZ1ZPkflXF7hbdj7JQ5YrgJd0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246412047449.45173968342885;
	Mon, 14 Dec 2026 16:36:52 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:31 +0000
Subject: [PATCH v2 13/22] dt-bindings: cpufreq: qcom-hw: document Camano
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-13-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the CPUFREQ Hardware on the Camano SoC.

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

