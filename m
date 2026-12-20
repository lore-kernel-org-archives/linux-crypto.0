Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729898;
	b=gbUboacHyk91lTyQ2wVE6/we3ax43gIqerPjTntGQoLwJmm5b50/tjtainjonDBtDtQ0
	 c7LsK3i03bBG+Sdkq41FOma44osduSdQd2LY5Nr4lv5Eie+T87/R+zRBWReUeybVE79lz
	 1zXcQRl1BKZaTi1HrCdZseRuMeo8yQ5Jqrzs4+DwwiPfJmfDbhVrS76KMGbjgrWvqJL7y
	 U/kE6jVWteGuSS3kurSkEcRreK8tgTr1JGK1ZVnj5QzFa4fI3b4Xj8Q8CgKeJWFjGR+e/
	 SFGU5TTgkkQu7VMF9h+qOOt9p5hV/YjdZNqpN6efSIwn/wPEE4A+ioMP79ATj1r4xmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VFLr8BRsNSjETljrcYb+BdH/E67ipFpSMHf3GJM9KZU=;
	b=sGT7jEPN80OAcVsSWf0useUyXs/HTQy/NJTgi6KT2jJfrnwD7wx02GG7qKEysoAvpnEG
	 /FmBIIxEsCLX9eirpsHf7fy+/x1ciMjkiqFAPFsVl5bBUwIK/Lv+JskXOZ6lz+e5PFQ+m
	 gzK4VRYX+HgKAGFDcTfLlX9ClqaZLWpWfrnlWhFkREhwR2ahEcFfGzpkfKul/hOOhfJw6
	 oAC/HWO8nIYKkeksesUZDHPxjNd/BUA4pQhuPC+tmkaFgnXcuRNx0vuNf68Xw6VshthMs
	 Kw4kDfy2JdNJuZ0zg4tQ68WvMYPDfDydla67M66gjj87M/CoZB1YwmmLMuYTT90A/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijt55kus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84BF606A32F;
	Sun, 20 Dec 2026 01:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijt55kus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524D31F000DC;
	Sun, 20 Dec 2026 01:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729898;
	bh=VFLr8BRsNSjETljrcYb+BdH/E67ipFpSMHf3GJM9KZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ijt55kusSeO10jEpsSk8gqR5Eu1D/RD4MfAQz8k6SREvME9ezGx39ZRzkGLixph1y
	 qGdZKoCNARJ6nfPX2IC5Or7oz3TgUggHsr42O9nGygoh3gIU8nTjf7xaLe5RxUb34U
	 tjIltnoAEuJ/TSsIw/Qpr6vqZQ8oSvk4zwEsrWhYI+mNnKiHMUD4xsqvInDVFDSLZx
	 ruoywERAMGAvzuluJlvxIEDbI2/Uy3zl/0CNhfmi/jJdao0aT6nojIc6H0w6qeX1kg
	 vgvpIbiOAblxVGPCIpYUKQMUT0nD8QClF8Pk46FI1Kr3AwcbXDWI7Hrq6JfymESqQn
	 Pkql778Bg9ywg==
Message-ID: <sashiko-outbox-280002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/25] tpm2-sessions: Resolve handle names before
 building commands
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
 Sakkinen" <jarkko.sakkinen@opinsys.fi>
In-Reply-To: <20261220011037.1461168-15-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-15-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 01:24:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: tpm2_read_public() header declaration lacks
  CONFIG_TCG_TPM2_HMAC guard
--

commit 55a65de3da359fa8be0a600734472525bfd16d91
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm2-sessions: Resolve handle names before building commands

This commit moves TPM handle Name resolution out of tpm_buf_append_name()
so callers resolve Names beforehand and pass them in, and exports
tpm2_read_public() for trusted keys.

> diff --git a/include/linux/tpm.h b/include/linux/tpm.h
> index f1a3dbf0f347a..e90d8d61789da 100644
> --- a/include/linux/tpm.h
> +++ b/include/linux/tpm.h

[ ... ]

> @@ -345,4 +346,6 @@ static inline int tpm_buf_check_hmac_response(struct =
tpm_chip *chip,
>  }
>  #endif	/* CONFIG_TCG_TPM2_HMAC */
> =20
> +int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
> +
>  #endif

[Severity: Low]
Should tpm2_read_public() be declared inside #ifdef CONFIG_TCG_TPM2_HMAC
with a matching #else stub, like the other session helpers right above it?

In drivers/char/tpm/tpm2-sessions.c, tpm2_read_public() and its export are
compiled only under CONFIG_TCG_TPM2_HMAC.  A caller that omits an
IS_ENABLED(CONFIG_TCG_TPM2_HMAC) guard compiles against this header and
fails at link or modpost time when CONFIG_TCG_TPM2_HMAC=3Dn.

Providing a static inline stub returning 0 under #else would match the
sibling session helpers and allow dropping the
IS_ENABLED(CONFIG_TCG_TPM2_HMAC) guards in trusted_tpm2.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D14
