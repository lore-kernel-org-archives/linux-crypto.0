Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466929;
	b=u6j20UbU98eyxS3jwClHHivjdfhAfzXfQXPpYAqRegHBDxql7PLcdGOjJXQvBUfpqw73
	 aOVp9ehHosN9jiGr8K8SxKuyL0x3pgPchStLU9vO4+XNIRRt/Ys+x9rnsRUDExq6V9O+s
	 InEr4YU2esayIMXV4ABRuS0UsV5SdSUIhjvw84NFdZRpprT4tI9MMWqIkgTNTYhSs03hW
	 kQxdjfTXHVeE88CJjOESpqDg4k5EtJjCKV0uX+2OjgXIxlN26y4OGQlDFSh8A/zXGERkL
	 MZVoLu3j6lfr93C7H9UdH5GwRXXORieR+Y1tVY66XQfIAcXztGrYW+fJypoShwxAT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6JVn6/DGCkeN+4OBL6y00+0ZbKCIuRASvJsFll5DdyY=;
	b=SNgLgh3GljG2XGFFDazVukC7XD1kI+dREiGjiwPrA4lip+2R7bJ1PTlgc8a3QORJTUZ7
	 Iwh5zcUyGNk675mQlLHusZuU4X2XfRt66NrzXYvypDF2id18b+cC/ONIRCV8BiJYSiEdd
	 f+0/V2V+lQRMS0gEM9LvBb5W0S8aB6xiO+yMIk6mQ4bT/8EZeICpPz6YJDQSHpVhTgNls
	 bh9LGnSho2H/gN72NZ2quy5dYSunQ4TdZjYERqScvAzOD5+uK/CDbtkQTgqDI6/wAItvY
	 g/yTFN0g8O4qMsbapb3zm32Ok3/TIKId2QbyZZtI6URLIsJyi9CjqTNL4Zet+8mAjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGZGuCqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7AC606A320;
	Thu, 17 Dec 2026 00:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGZGuCqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7546F1F00936;
	Thu, 17 Dec 2026 00:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466928;
	bh=6JVn6/DGCkeN+4OBL6y00+0ZbKCIuRASvJsFll5DdyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JGZGuCqEsnumBFXDteaTmZ8IR7Bpn0saEhKwybbY0TTr030uiXOY7m+a7kOE1cZsh
	 pHM7sZHwUtUsi6UwDp7Vp4FXse8nE/339NpG7MYjMuWX5APy0KPu7JaiyZxp6mqiSc
	 NAsY7E1lo2mb0qK7VrbaW0jdnzH9DgFyeX3ZLsmAFD0TgJHHLjCCG/qIjyIhgiC1L0
	 GHFLdc6mYvVGHgvJsT2ZYdQThkRM+zND1BG1NVMyeaBjhih7LX2UagCAo6w5Jz/WnE
	 tLN0zrUpod9QT7v8LyR+hbJmU5TCXWbpaGzo0HdtyTskuWnPcJSkGd/N/hO2+GVYvc
	 q/uCUCg0Wc5Xg==
Message-ID: <sashiko-outbox-274226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/37] KEYS: trusted: Allow TPM2 blobauth up to the
 largest name digest
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: "Jarkko Sakkinen" <jarkko.sakkinen@opinsys.fi>, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Hannes
 Reinecke" <hare@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "sigma
 star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261217000802.3450604-14-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-14-jarkko@kernel.org>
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
Date: Thu, 17 Dec 2026 00:22:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KEYS: trusted: missing blobauth_len check in
  tpm2_seal_trusted()
--

commit 355ebe5e88536b5c293b1f39ea955f3ea9a8ccd0
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

KEYS: trusted: Allow TPM2 blobauth up to the largest name digest

This commit widens the trusted key blobauth buffer and the TPM2 HMAC session
passphrase buffer to TPM2_MAX_DIGEST_SIZE so TPM 2.0 keys can use
authorization values longer than 20 bytes.

> diff --git a/include/keys/trusted_tpm.h b/include/keys/trusted_tpm.h
> index 9a83269821e5e..e099cec33afbd 100644
> --- a/include/keys/trusted_tpm.h
> +++ b/include/keys/trusted_tpm.h

[ ... ]

> @@ -10,7 +11,7 @@ struct trusted_key_tpm {
>  	u32 keyhandle;
>  	unsigned char keyauth[TPM_DIGEST_SIZE];
>  	u32 blobauth_len;
> -	unsigned char blobauth[TPM_DIGEST_SIZE];
> +	unsigned char blobauth[TPM2_MAX_DIGEST_SIZE];
>  	u32 pcrinfo_len;
>  	unsigned char pcrinfo[MAX_PCRINFO_SIZE];
>  	int pcrlock;

[Severity: Medium]
Should tpm2_seal_trusted() reject private->blobauth_len when it exceeds
hash_digest_size[private->hash]?

Widening blobauth to TPM2_MAX_DIGEST_SIZE lets getoptions() accept up to
64-byte passwords regardless of private->hash.  Sealing a key with a
33-to-64-byte password under the default SHA-256 now starts a session and
sends TPM2_Create instead of failing early with -EINVAL.

The TPM rejects the oversized userAuth with TPM_RC_SIZE, causing
tpm_transmit_cmd() to log a dev_err() and tpm_ret_to_err() to return -EPERM
to userspace instead of -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217000802.3450=
604-1-jarkko@kernel.org?part=3D13
