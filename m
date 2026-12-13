Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178511;
	b=poc7nKXUsVFgnhj6ctphZQ4y0m5gz64dHe98R38Yla19CmC3w/FmrerKpPX+pQldyAGC
	 NfkEJC2fWG3bRfzcxgoSy7VOFvpHnfKglcfHWiNC5yeQIzD4HVbvyCrZlB+O9W3wUo8f3
	 b4MK3RjHxhE9W4olcawriH+CiIXLxg3jZzk7ZR78UdPjYF0h0IVDVq9ZaDQWhMbJwt+Qo
	 tklwxd4/TQ7MbhP67renlV7oNZ+70P0UQJ0UeUzaxSwCrbrmIjR/UeMyf0ncYV+sAflRl
	 EWRGsUwj127SaluLCGmMA0BvsPSJqlh8KJGU7NHnAUwMIYsKL59Q94i+EhdiGtdY1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z6s1snjTQWgDIqvhMR68+H9JyGU7kCzsPdA02+9jBCk=;
	b=qZmSr397YZ9J9m9t15nDp9YNsjHFLnpLmNpOG5UUE66L2okoj2CvKg2e/lEKVNSVjPfH
	 xxp93qCg7i4YtdUuKQpDSJwEHV4qZ0LnH6bZJ2lJtFnoHFh/f6pG9j72oJSIUmP8RWWvL
	 sTrSLYsmHOklfSaqxFDbgMRXg9ntWZL4FT1mXlq2qZwX0QkyQrn203G/+KYpnfM6CFoLu
	 uxxX7jpVtGqA8L8cecZ34LolaSyecuKBVwx+qPoKS40udgeEmCk9fu67Q9Tk80R+tcWXE
	 +nnbWW1lnOGpifsP1QxO4/JrqEGTDjya4mEaeuaBN/xf7Oz2WWkf2KaMdQl1EepVVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHH+3bbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C81B606A32C;
	Sun, 13 Dec 2026 16:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHH+3bbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC791F01803;
	Sun, 13 Dec 2026 16:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178511;
	bh=z6s1snjTQWgDIqvhMR68+H9JyGU7kCzsPdA02+9jBCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LHH+3bbvHJVJh5YkSCNLAucJryJG7g/J9Nclq+pGlypTzOAYZB7uh1JXJN1BbGLvy
	 fLA0Q7AQo8U7zPfgyaixUp8WWf/f2mPOw76NmSiAunL4H7jKI0DuAhzwsqKZ/vLHeC
	 ySH7ew30gn4jYv33tpczptqMDlnwnzU6eX5gDlRx1/YfmLdSYzPKWGbh5RUXy5JQnB
	 IqURLMZJC2i6N+0So5E3NyBur7wtidjYsnrukyw1dNZPbwS5c1yHuuF42fHMjZ36/F
	 MTIDCgmWG145q20M7wxvP0TsyJwRakWXF56OXlyQUDidqxmeVdm2Z+mZ2KAGbaEE2b
	 JdtJtpTAu8o/g==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Demeter Barna <me@fromdisposition.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 0/2] arm64: dts: qcom: sm8350: Add the inline crypto engine
Date: Sun, 13 Dec 2026 10:14:44 -0600
Message-ID: <179717849270.1234987.17378773890176170806.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-b4-sm8350-ice-v3-0-39c5b4f562cd@fromdisposition.org>
References: <20261127-b4-sm8350-ice-v3-0-39c5b4f562cd@fromdisposition.org>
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
Content-Transfer-Encoding: 8bit


On Fri, 27 Nov 2026 15:24:24 +0000, Demeter Barna wrote:
> SM8350 has an inline crypto engine (ICE v3.2.0) next to its UFS host,
> but sm8350.dtsi does not describe it, so ufs-qcom runs without inline
> encryption. Add the compatible to the binding and the node to
> sm8350.dtsi, as on SM8450.
> 
> The TrustZone offers the raw-key SCM calls but not
> GENERATE/PREPARE/IMPORT_ICE_KEY, so qcom-ice uses raw keys.
> 
> [...]

Applied, thanks!

[2/2] arm64: dts: qcom: sm8350: Add the inline crypto engine
      commit: 2b52f7db610f9c90be897cf259f39121fc94dd69

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
