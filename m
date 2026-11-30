Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039059;
	b=OqfonNLyps4Tjl7tpK4G6UjmT4ZSAMRYaG2Q3BTYJe1HfwTPDTjmewjeoC5XHGEoKNZL
	 TX2qC/Xpqek5Gtn6qrp+WMZWLM5BQxxTppJ6Hiyh5B1t1SKHf2kQLLFN5Jbm/tKqplOF/
	 TVLk3jIhsaKQ9yEKHzQQu2OSM1oH5e+HS8ctJ7MUQyXsixzcrjNvHRtFTG7OIjZMS478o
	 6IVwEY/AOMcVtr0YRcZKObyKmgSXnuLd8B3pTXINXc3sYLnWwnypF1wUkuZRhVy92ZRFo
	 za4cWbqtTRnhQrlfZIPYittihDHtn7Qg2gm6KzXj+cGjxhckIua4oKJ0eS7Up1NFVZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039059;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=PtjmsOwrlWvs/kJQzZzQg2XuT2P1/LmUL0hgMljNFxo=;
	b=fk+4/VnuefENWC7cOsw+ekoRfK5+ilDdPNzWnp8l5WvvNnU0IecgwvmT1UqDub4O8mJq
	 mLAdUk3qKEIk1EYu4ljLRKcekP0LF6uytwom+L1/hw91rw22soklXWlbBI2g+02Xcgqc5
	 uiWgmwoKRKeEtXPaeKx4dopa0QQAKIcb+QNxU01pj36Sq4L+f25f2qNKF92KFGz72dYO7
	 wgYqCStDB+YJQ+sUgUkcK2TsmTQdV7/spTjKu7fj2nH+QPeim8SYQYm9qVyGXlieTQDmm
	 YwOfDLDB0bxUiOTsOD6myixy4vQRz3bvVFZf7p9HRU18KK82LsICptRIyLx/K5nxfsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fWIIK2BN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.123
Received: from sender5-pp-g123.zoho.com (sender5-pp-g123.zoho.com [165.173.182.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721A0606A320
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fWIIK2BN
ARC-Seal: i=1; a=rsa-sha256; t=1796039023; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=X7Xny4fHWl8PjXRzN0pO6rqCiRUrThTpciylGSIVdZTqBhsA3n4ppET14NlhmldrzV+8WA3eZjHCcoD9LCzIiZ8IwKfI6A5pAML3rKeIQxOfcNHrp9uNL+FLUEBEO7vnjmj8fnGMl52CcrULeKawO3+ub2XpgKe3SDHX19Bbj48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796039023; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PtjmsOwrlWvs/kJQzZzQg2XuT2P1/LmUL0hgMljNFxo=; 
	b=I0dcll1TlzO0v5yfHgy+yLNUW7p16rEENOjVQr+GMSWm4YQjrdUsNxO5Ji2FIecrVbCrfkO0sJi/a2ehyiX+sAeGvcIxhYhH5mtbsh7xHcebOnyWOIyN0jZSKabWHFbCcrHQp3EY28HUlBHgg9a45/ULHIgvWOi8rj1eXnuvpRc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=fWIIK2BNzunMHeBvfdxuZN5L8g/yRbt+DJSWcAIgKuetpFWle2Owz/KNimZd4STuPLUOEvULWNzs3yX4zkHK0lU7EX9PzePAQbK4oB0o1qzODQIybcCsgmd9CqwRSlj8Sk66zTKaXpMgr0Ci/Zvp4wRGEU5S9BjjFhHFYdtb9O4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=PtjmsOwrlWvs/kJQzZzQg2XuT2P1/LmUL0hgMljNFxo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796039020981195.78767242641607;
	Mon, 30 Nov 2026 03:43:40 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Daniel Golle <daniel@makrotopia.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Heiko Stuebner <heiko@sntech.de>,
 Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject:
 Re: [PATCH] hwrng: rockchip - handle reset deassertion errors in probe
Date: Mon, 30 Nov 2026 12:43:35 +0100
Message-ID: <LUJ0Hv_lSZ-inrMBSS0Lrw@collabora.com>
In-Reply-To:
 <179598034269.2.13563565241278722159.pattern-ext-132.23@gmail.com>
References: <179598034269.2.13563565241278722159.pattern-ext-132.23@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Sunday, 29 November 2026 20:25:33 Central European Standard Time Jiawen Liu wrote:
> The RK3588 RNG uses an SCMI reset. After assertion succeeds, the
> deassert request can fail before reaching firmware, for example if SCMI
> cannot allocate a transmit transfer. rk_rng_probe() ignores the error
> and can register an RNG that remains in reset and cannot supply data.
> 
> Return the deassertion error through dev_err_probe() before setting up
> runtime PM or registering the hwrng. Keep the reset delay and rely on
> the existing managed resource cleanup.
> 
> Verification
> included static control-flow review, git diff --check, checkpatch, and
> driver object builds for ARM64 Rockchip with SCMI reset enabled and for
> x86-64 COMPILE_TEST with reset and PM disabled. Runtime and hardware
> reproduction was not performed.
> 
> Fixes: 8eff8eb83fc0 ("hwrng: rockchip - add support for rk3588's standalone TRNG")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/char/hw_random/rockchip-rng.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/char/hw_random/rockchip-rng.c b/drivers/char/hw_random/rockchip-rng.c
> index fc389832c72f5..e6259831c3e7e 100644
> --- a/drivers/char/hw_random/rockchip-rng.c
> +++ b/drivers/char/hw_random/rockchip-rng.c
> @@ -414,7 +414,9 @@ static int rk_rng_probe(struct platform_device *pdev)
>  
>  		reset_control_assert(rst);
>  		udelay(2);
> -		reset_control_deassert(rst);
> +		ret = reset_control_deassert(rst);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to deassert reset\n");
>  	}
>  
>  	platform_set_drvdata(pdev, rk_rng);
> 

Anyone can inspect the publicly available RK3588 SCMI reset implementation
in TF-A[1] and see that there is no possibility for an implemented reset to
ever return an error. That's not by happenstance either: there's simply no
meaningful way for the hardware to communicate a failure here.

For the case where the SCMI reset is not implemented, SCMI_NOT_FOUND or
SCMI_NOT_SUPPORTED can be returned[2], but since Rockchip hardware will
work fine without explicitly triggering a reset, I believe it is in the
user's interest to not error out driver probe in this scenario. Plus the
prior assert call would've already failed the same way, which is not
handled in this patch.

Consequently, this does nothing and only adds dead code (and a string to
.text), and should therefore not be applied.

Kind regards,
Nicolas Frattaroli

[1]: https://github.com/TrustedFirmware-A/trusted-firmware-a/blob/main/plat/rockchip/rk3588/drivers/scmi/rk3588_rstd.c#L30-L39
[2]: https://github.com/TrustedFirmware-A/trusted-firmware-a/blob/main/plat/rockchip/common/scmi/scmi_rstd.c#L59-L74


