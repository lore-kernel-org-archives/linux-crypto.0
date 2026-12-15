Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341317;
	b=ej73W3F9app4Go7WIiUVreuykmLN8xJLLR8ylCUqqz4pyxQ3QKBkEvZFE5q8rlb4RtUE
	 qDlpznoHXCLv/QzmaNsE7v/l85kBdVdzeBJ+ls+8kIIlPeWfwYf8KSttmh8ZpuOW2lmOo
	 8IvQUgDDPpRbriYmmsBpy3MafPrGssIkHLw3XRCfPkevnfDtavdPatzA/DT2MOGS/jptf
	 p0Lr4lwbqlP17u8FYyQpDHJ8S6cdRrTEnRQMzszr/PmjageZjAe/sNogLyxYSnLXODciS
	 vAJizZ+IJweUJriYF1LBUsjX04C+kWMSxYSCms6VD+G4RiOnShIDHVBgf7fLj1HhEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341317;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vcfdeEMi0j/p/9zJI7COK9n1c2JLk8nWwIYstefSAMw=;
	b=PpxeVJPFPFlCERfKqckMuu+3E12JeMCkp0sx7Zy+vriqtXTBZfa108gfZjISY0lbs9XS
	 RqPvqt/JQUDMc6I6yNfbzaVkwpWrm8dD0z83hvCYEQQU172qMEgZRIU1xmRAXequLN3KG
	 WtfcqlR4dkNsqbdGD4iFqKuJ3aaDTCpEnSEJgOqfPwWwv+whxgm6e+v6tI+kcVYw5c4V6
	 h8nRRigGKvO/ycdi31VagKa7WAaF4Fk7TzeCWS2pEZkWiAE/vETF38E70DnJ6VOM245k+
	 7GIvTPb7Wqxi/eXDMWLGCiSUkaGthuORGU7Yb/NnHPQQgyDUIvVlilT6O3qnJBGnrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2IKd+h9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E906F60A2637;
	Tue, 15 Dec 2026 13:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2IKd+h9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4A0311F0157D;
	Tue, 15 Dec 2026 13:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341316;
	bh=vcfdeEMi0j/p/9zJI7COK9n1c2JLk8nWwIYstefSAMw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2IKd+h9ctBkGAIIZmscg7CbSzxAxR8ZTcbphB8Q6Gec9fekgBDf1MbNYfOjaKnrp
	 ab03d66uVbbOKzIdBQ3I650sj24OXmQZ3qDCEXMYlb8otNAo4SyYjhM8WQ8Bt0LAYA
	 7kacse4efJJS5fnn7a8EbenNMK7xS2u6JJ6jTF/mWrOi/gcRFWpkE9jRUBFrLIMpn/
	 bgCAepXumz/xoZVzdBIhcbjl7blr41LcqW/sYV5Sg3rZIAMOdHz4p8MMTG6HnP54BZ
	 P8p094uovht4TmufUMHTAEkeKfLwOsdguVynMrvIYaenQKqGnCN47Kko2iBKy18K/d
	 BIWCXpoQ2l4TQ==
Date: Tue, 15 Dec 2026 14:28:32 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 04/22] dt-bindings: qcom,pdc: document the Camano
 Power Domain Controller
Message-ID: <ahezeghwrxzjte2ridpanupriom4xrhe3j57nuf74noq7tc3kz@adq3mikageed>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-4-05cf157bf454@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-4-05cf157bf454@inferno0230.in>

On Mon, Dec 14, 2026 at 11:06:22AM +0000, Aditya Choudhury wrote:
> Document the Power Domain Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
