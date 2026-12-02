Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212822;
	b=3OgseXQtzDSSObMZcvx8kSNV7BKyMozybVOoV+KyvLMgG75rpGsnxOt4IRFj0kT4oGTk
	 6TmihL3mmkrMl4EkCB/6/CcW2ZzXSOeHQpDe7KWf5+h9wnk7MDMl+t8RWGKSB1zUUkoji
	 U1YD5rv0dGunwEeEwDSQRM6Lp8nSgc0Lwvwj1AlNtnDY8eeDURd9lJrPknadfePo1faFN
	 ZV4qNhwBewMmDhr5C3VtRJYhgERZrPABujESiuzOYDN/OTdyEtHkNGPnfKEYw80pvpsBJ
	 47mzGdJaKuNoT5dWYLJeVUcta5XgAphEF7X7ApttC3C0vpGmsXSzXZIvv3ucFo5ewUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Whb9GWV+Pvav8fOvrckOYvEchGlGNR4g+ROlwt3JdVk=;
	b=inTEow5wMqDROGwt9XHW3e2M703T/UaUEL4ZHotxrc4hUIgMuPXYqPcAJrD0MrKzIOjI
	 9xuCa6eIiiM9CXx7Fa3htBC4gxwWNwOrl9dU9nyRb6vSloo0qHAksWfqrgNRJdG7ehP+J
	 dOhX+wN5fHeUYGw4Fnj7y/17gaqswQW+CayktWkuniLEcLk/MvaSOhT+kow2wan0ftj3O
	 wpE/2muEWp1adT4dx8B2bHq7hoqdzXDj9m/3UZnzWYSP6gsVE7OO9BAOR19iVGXtvZAy3
	 CF3DmApCMLPTzingRGzhjTG1Ehze9OPYWK6Hh63QI7uC/VHj0ArPvDKhKHBbfMLMPGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bxb4N/ah";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAB6606A33A
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 12:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bxb4N/ah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C801F00899;
	Wed,  2 Dec 2026 12:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796212822;
	bh=Whb9GWV+Pvav8fOvrckOYvEchGlGNR4g+ROlwt3JdVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bxb4N/ahGW8DBLnzZELhHWUgo7XpyZHjnjTf4R+gsfZqJEPOIn8fP3D/OAp9MtZef
	 w18I/VDGkN3kt7V+9MlQS2P4RsmvNoNASat5N9dwl/3jx8iEq3z7szsp3BygkGap1L
	 Z3gARA7M4XGme/jk2g2nNWsjZFpPnoOCdIP1WwhfXdowJSmu33cWUqWnjLUP7lIQ6R
	 hW6fOJdYvreWicTiat5x7hRDlBqSUlLAtcjCROv38UDEhsQq/P7056ZqVKxVx/yhH+
	 GQ/O3eB/lrSVj/A17+i8U0/MdglWvCSHUdDstfDKeHDmq380xYrHJKga7n3OV0/g+w
	 vZT7RTO5eol2Q==
Message-ID: <sashiko-outbox-245648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] tpm: loongson: reject an undersized DMA window
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fang Xieyan" <fangxy@xiaopeng.com>, "Qunqin Zhao" <zhaoqunqin@loongson.cn>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: "Jason Gunthorpe" <jgg@ziepe.ca>, "Yinggang Gu" <guyinggang@loongson.cn>, "Lee
 Jones" <lee@kernel.org>, "Huacai Chen" <chenhuacai@kernel.org>, linux-crypto@vger.kernel.org, "Lin
 Qiaojie" <linqj@xiaopeng.com>
In-Reply-To: <20261202114445.37551-1-fangxy@xiaopeng.com>
References: <20261202114445.37551-1-fangxy@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:00:21 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tpm: loongson: probe rejects 4KB DMA window due to 8KB
  TPM_BUFSIZE
--

commit 99e627b732ef70357aa6e5acc30fcca7ecbd8581
Author: Fang Xieyan <fangxy@xiaopeng.com>

tpm: loongson: reject an undersized DMA window

This commit rejects Loongson TPM devices whose per-engine DMA window is
smaller than TPM_BUFSIZE at probe time and reads cmd_ret->data_len once
with READ_ONCE() in tpm_loongson_recv().

> diff --git a/drivers/char/tpm/tpm_loongson.c b/drivers/char/tpm/tpm_loong=
son.c
> index 9e50250763d16..bbb131097d39f 100644
> --- a/drivers/char/tpm/tpm_loongson.c
> +++ b/drivers/char/tpm/tpm_loongson.c
[ ... ]
> @@ -58,6 +60,13 @@ static int tpm_loongson_probe(struct platform_device *=
pdev)
>  	tpm_engine =3D loongson_se_init_engine(dev->parent, SE_ENGINE_TPM);
>  	if (!tpm_engine)
>  		return -ENODEV;
> +
> +	if (tpm_engine->buffer_size < TPM_BUFSIZE) {
> +		dev_err(dev, "TPM DMA window too small: %u < %u\n",
> +			tpm_engine->buffer_size, TPM_BUFSIZE);
> +		return -EINVAL;
> +	}
> +
>  	cmd =3D tpm_engine->command;
>  	cmd->cmd_id =3D SE_CMD_TPM;
>  	cmd->data_off =3D tpm_engine->buffer_off;

[Severity: Medium]
Does checking tpm_engine->buffer_size < TPM_BUFSIZE cause a probe
regression on platforms with a 4096-byte per-engine DMA window (64 KiB
total dmam_size)?

The commit message assumes TPM_BUFSIZE is 4096, but commit 1e41cfc5549c
("tpm: Increase TPM_BUFSIZE to 8KB for chunking support") raised
TPM_BUFSIZE in include/linux/tpm_command.h to 8192 so the core can build
larger commands for transports with chunking while smaller fixed-window
transports enforce their own buffer limits in send() and recv().
Requiring buffer_size >=3D TPM_BUFSIZE here rejects 4 KiB windows with
-EINVAL and makes the count > tpm_engine->buffer_size check in
tpm_loongson_send() unreachable because tpm_try_transmit() already clamps
transfers to TPM_BUFSIZE.

Could tpm_loongson_recv() bound data_len against both count and
tpm_engine->buffer_size instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202114445.3755=
1-1-fangxy@xiaopeng.com?part=3D1
