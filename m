Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729703;
	b=xxiVEe7Kvcz3/QeE6WhLkL0x6b4qlJS5ptacTjx10Pn1zaB+uV36LwOpwyFabUdWZkiI
	 NT6b7AJ6rgSBjuIQOENvFP3hLwliq8e7THcY2zMAjulvfz/V2Z5sY9J/UwKDzO32F+CPb
	 P595KmZaLMHKcqgm6auIzB1zwFbclCMGXY5l8Z0dIAQ4oRRUgwt/u5TsUg8NdwHwgYpaB
	 kD/lPlb15f6RmhaObyKrloJ7lvdFkwKlAgHebN8vQVkNQ5AO+q2RzLic1181JHLNE1XHV
	 FQ4AG8eJPsqZMJT47Uwh0snKs6iFZcxXa2YoigGf5Kl+9FQrAWo5+zBOOD6iZImqTrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ngPq3qSkCk//r/P12fFYg/F/GbSBoC6dK8BGwiokwg8=;
	b=wiY/ACjoe5zekA6rpnwLHHfPLOtsXF/+eSSGuWwf7hCOnx6MmigMvMLTHdhkwj3D/grH
	 8dbyMf4qDPLtooWQpupU6OtNHtLKHY7zFZtfFYnL/4LLNhHB0581SvdOJTRhGevZj3Yhi
	 twNERHmiCuLURqJ0lrgBvZ2QXviiT7Vx5iLrC9qj+K98c2k6k49NYLUqIKQ9QLYft5ZNd
	 JHx9b9WiLbx2rSB0Yh5btXqxuMF5LFVErCcDtdHVMGMSRKVRSoIaIpdLXIuL9JgwmMu6z
	 HGrj7BSj1H2D9gYhPeykHDM4jHOxSjs8zM5Y9lVc34DQIC58vY+uZA7dMdOl4n1fcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ybgwx1zo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B204F606A32F;
	Sun, 20 Dec 2026 01:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ybgwx1zo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E870E1F000D9;
	Sun, 20 Dec 2026 01:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729703;
	bh=ngPq3qSkCk//r/P12fFYg/F/GbSBoC6dK8BGwiokwg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ybgwx1zo1PWVKrD2ANToNZyWt6j6Zu+ktEGREKIt3fQRaUW3KBEpaoaAP/jfLkxSi
	 GPBoDpnIRNx+TdsDHj/nTx0OxAkQdFYUiIOvDE0wRE6OKmMzScaMz7NNK5rKBWn0YH
	 0/fyBfHwx4sPRPYN7X24CZKGlOAUKR4auBUdf4uyvzH/fDZ3U/eubjSopmiGriVV9N
	 TBK3s9wtu6v8J7j3l2NgJytHxvErtMmYbB8VpMMZysLrg2lwkYsbmwevp0UDiFSTe7
	 ENI+yOoXkEUt/EG18lvxNK4mECjXcKZGAWNJEbfn8CqgbJaiMEcdkBwpdqvmESrw+g
	 N3/abQsWDVU+g==
Message-ID: <sashiko-outbox-279990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/25] tpm: Look up command attributes once per TPM
 space command
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ard
 Biesheuvel" <ardb@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1Mg?=
 =?utf-8?b?R1JPVVAp?= <chleroy@kernel.org>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jasob
 Gunthorpe" <jason.gunthorpe@obsidianresearch.com>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Kees Cook" <kees@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Nicholas Piggin" <npiggin@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Stefan Berger" <stefanb@linux.vnet.ibm.com>, "Jarkko
 Sakkinen" <jarkko.sakkinen@opinsys.fi>, "Jonathan McDowell" <noodles@meta.com>
In-Reply-To: <20261220011037.1461168-10-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-10-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 01:21:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: tpm_command.h uses BIT() and GENMASK() without including
  linux/bits.h
--

commit f4a3612015d71437ab8198dde97ad643b762a406
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm: Look up command attributes once per TPM space command

This commit looks up command attributes once during TPM space command
validation, stores them in chip->last_cc_attrs, and reuses them during
command and response mapping instead of searching cc_attrs_tbl again.

> diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
> index 9ea1ee3cbef18..900bb30482a2c 100644
> --- a/include/linux/tpm_command.h
> +++ b/include/linux/tpm_command.h
> @@ -258,6 +258,8 @@ enum tpm2_cc_attrs {
>  	TPM2_CC_ATTR_VENDOR	=3D 29,
>  };
> =20
> +#define TPM2_CC_MASK (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0))

[Severity: Low]
Should include/linux/tpm_command.h include linux/bits.h for BIT() and
GENMASK()?  The header currently only includes crypto/sha2.h, which does not
pull in linux/bits.h, so a caller that includes linux/tpm_command.h on its
own and expands TPM2_CC_MASK will fail to build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D9
