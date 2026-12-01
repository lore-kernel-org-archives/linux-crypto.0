Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142363;
	b=BJzdpGPsxcE9joxmkE4VqhX1wF3Hbk3Rv/jiyrneKZms6DlspGWXALZsCc0EbXmtuGsZ
	 R/LKEremt4gOqVph2FPA6fGxNRIWsFpIDRLeW/hfxh7HANfeTdG5N6uvJnYo4Nvf8K9zo
	 zOxpBW1zyn6LQDqKdfABHoRf2x3OBAn4UXxzVR0z5I58uLZwiaboU4hxsL/Z6iK1Wx+uN
	 hQjrJ9cRpOSXfHcLrfTb8yYPi2vVevGch8sHrQbsE+/JPwWNjB8NoTa2rexVUnklw69vr
	 lp5sx8W63qTukjKiILzwBTSfRr9Hi92/BZKBPkvUyxVtm7vm9EzJu42Stb8QH/ygXzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142363;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e5hwMOpgnh97K0KlCvu/JU2uk1S3JktLt3SGg4ktLFc=;
	b=pRIrW0oDPPfrpoStoXVN3lIonyCACl5oeCxZPqr6fJIwDZ4JsK75z4tgrjmuhnHdV0WE
	 iVLx/4RInqrsxeuuPsx6E1oCiAZHOP3ABivuPCYXlVqyuTsE5MtC/mC8LvaarU7DtAqTo
	 Gfnzvri2EJrgqK4wBIzcD2ZfF15kspke5BFXRzmPyyxpt6W431GjBGn3x1ESiOkFvSHx9
	 cv82gN8JEukYDpIDEBFh0etOWgXxBXvuwG++J+X6RrXTnNO/lvUE/u+k20LiCAWJjAVBj
	 2vrhS2A2oJ7GSguwLwVDdHFpqBJK883/gwDtU5ncxqeR9FxGYDdmTEy4INeCefIlzrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw4VVw8n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 14911606A68D;
	Tue,  1 Dec 2026 16:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw4VVw8n
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 16D3C1F000C1;
	Tue,  1 Dec 2026 16:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142362;
	bh=e5hwMOpgnh97K0KlCvu/JU2uk1S3JktLt3SGg4ktLFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fw4VVw8nhlhh0A4l9zNnGM/mK93XBG0BByKbIL2E/BzNVCG8uzjSawe7rDBjnzOAl
	 jw26l5rE/B4wgcZeJp69ErYLVs8N0KIypNm0R7tN9c6g52TbWRxEH5Wf4hpC2kbdWC
	 TisLvCNe1C+MQYWMyWjr3MwPEK+DW6V1hcV4POANOO732PUrK226qrmVaDvNrL0TN+
	 zzHn0mG+DntwnzYnf6HPdWH/8/QI1NDQEC9Rf/l6v1Pfa8MHEZfv/o04RZjlUcduUW
	 pmX75qFwkoCJh5M1dutLvljrlK4NM4Fl+S9VOafKRh97Ks9uDUMd2FXesMyfZjvzOY
	 YbYMpiMT6BE6A==
Date: Tue, 1 Dec 2026 18:25:58 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Dan Carpenter <dan@pereq.eu>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Subject: Re: [PATCH 4/5] pkcs7: Reset the signer identifier fields and check
 them
Message-ID: <aw71FjQrrlN-NhrD@kernel.org>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
 <20261201-pkcs7-v1-4-ace9edcd1a53@pereq.eu>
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
In-Reply-To: <20261201-pkcs7-v1-4-ace9edcd1a53@pereq.eu>

On Tue, Dec 01, 2026 at 11:22:30AM +0300, Dan Carpenter wrote:
> This bug isn't very serious.

Why I need to think about this?

> 
> The SignerInfo can be either version 1 or version 3.  For version 1
> we use ->raw_serial and ->raw_issuer.  For version 3 we use
> ->raw_skid.  The problem is that these fields are not cleared at the
> start so we could accidentally use whatever was put there by the
> previous caller.
> 
> Clear the fields in pkcs7_note_signerinfo_version(), which is called
> at the start of each SignerInfo.  Add a check in pkcs7_note_signed_info()
> to ensure that the fields are set correctly.
> 
> The malformed packets would eventually fail anyway so the impact of
> this bug is minimal.  The difference is that now we return -EBADMSG
> instead of -EINVAL or -EKEYREJECTED.
> 
> Fixes: 60d65cacd7c2 ("PKCS#7: Support CMS messages also [RFC5652]")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  crypto/asymmetric_keys/pkcs7_parser.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
> index 7f00e45a33cf..b95205ede202 100644
> --- a/crypto/asymmetric_keys/pkcs7_parser.c
> +++ b/crypto/asymmetric_keys/pkcs7_parser.c
> @@ -400,6 +400,13 @@ int pkcs7_note_signerinfo_version(void *context, size_t hdrlen,
>  	struct pkcs7_parse_context *ctx = context;
>  	unsigned version;
>  
> +	ctx->raw_serial = NULL;
> +	ctx->raw_serial_size = 0;
> +	ctx->raw_issuer = NULL;
> +	ctx->raw_issuer_size = 0;
> +	ctx->raw_skid = NULL;
> +	ctx->raw_skid_size = 0;
> +
>  	if (vlen != 1)
>  		goto unsupported;
>  
> @@ -714,6 +721,13 @@ int pkcs7_note_signed_info(void *context, size_t hdrlen,
>  		return -EBADMSG;
>  	}
>  
> +	/* The sid must be of the form that the version calls for */
> +	if (ctx->expect_skid ? !ctx->raw_skid_size :
> +			       !ctx->raw_serial || !ctx->raw_issuer) {
> +		pr_warn("SignerInfo sid does not match its version\n");
> +		return -EBADMSG;
> +	}
> +
>  	/* Generate cert issuer + serial number key ID */
>  	if (!ctx->expect_skid) {
>  		kid = asymmetric_key_generate_id(ctx->raw_serial,
> 
> -- 
> 2.53.0
> 

Br, Jarkko
