Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461775;
	b=yUuagZhbPwXyltBWHNvyinuEserHsdvrzOQ3t6kfbqrQHh6P5e4CCusung3Rl6bsjUF+
	 KUbH5226Is549oTvraEGGnMvGqrYINOv/ytq6umIwpJeCwoVSd06XvYjt862RatsXiQQf
	 yslOUT+8/abAsEYgShjLc378p39cF50yDL/VBJmriwHokvqEiGyIPgqug0YGEETctUcih
	 lHohgYrFd0Q+kapJJ+S1c0MFhlf7jPFHRBVrS1OoUHKYHJUU6MRu6KrB1ygp4QF4ezPGD
	 c89vpj3CMsEKZsr3yHX2h+3hKkS5uO47h6opvdTTX9okWWlP3cXk1fcwSJqt5+JDJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q6Kr98cfW8N5g/pCeg5BZ4flcWv4cFeIphVe88jr/Mw=;
	b=0QZ3utKlqJOux8SRt+AvhKLp4vvRxZzZ5yFhH0x2irk7DSI6JLWQ5g4PiIUql3cAc49U
	 FhquujKCOU/WItdKczfWKYBNIXDbvb4NaSjo1oq3TLVXvWf9vex+RX4Ytl3ksghpXJ3R4
	 Edr7Xvi3oV9dqG8bP2WpXJ/kuFc8+a3TNTCYBTM/syobM3s4UVbUalWMtEQqBNcMLTRxj
	 XMa8w2xUMt/pzeRryu0wPt7MWItTNxgz2aljKWPDttMKA9WmSo29zAjgFxE3U1JRyOmSr
	 mlqnU2DpV0aiRsW+Rg8TyrQuNq4sQlhGDvj3WP0QBvqaXNkoN5FeOL56l4HIr5FDTOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVO26THr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0912A606A331;
	Wed, 16 Dec 2026 22:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVO26THr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2A7DB1F01566;
	Wed, 16 Dec 2026 22:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461774;
	bh=q6Kr98cfW8N5g/pCeg5BZ4flcWv4cFeIphVe88jr/Mw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YVO26THr4Vbs9Cglvr8zy+/Tzqe59n8+RTzzCfKYiJ1YmdrRhVu/wKhoCj3jPOcnY
	 SR11dCQU+RsQ98kevQICqCZ5exdx96jH5eFG6FmLNkHOK4mdh8fiLfH9pf5xa/eI/p
	 TfogVgcoWnROI/+Y458DXGeBVo0nx4pEAusaHcay8glWH+b/+tymhVLNonpPkqys8Z
	 4O6vl0eLLUg7EdHLXOEzgqaKk68ON+XCUBXQSy+HRGNjqSrFD0/FaTHZ16pN9nqEqU
	 RlSqQjmdqd51rXnhJpBNJYCLxLB2kVby9MMe4biv6q9TR3Vov3BASfUh58/16dgZr6
	 neMoj/AGjUsVw==
Date: Thu, 17 Dec 2026 00:56:10 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 33/37] KEYS: trusted: Support signed TPMKey policies
 with PolicyAuthorize
Message-ID: <ayMXCpwgzuy2Cv_E@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-34-jarkko@kernel.org>
 <sashiko-outbox-274075@kernel.org>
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
In-Reply-To: <sashiko-outbox-274075@kernel.org>

On Wed, Dec 16, 2026 at 09:59:14PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] keys: tpm2_policy_try_paths() selects non-unseal
>   PolicyCommandCode branch
> - [Medium] keys: PolicyAuthorize uses signer->alg instead of
>   policy->hash_alg for aHash

--- a/security/keys/trusted-keys/trusted_tpm2_policy.c
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -538,6 +538,12 @@ static int tpm2_policy_try_paths(struct tpm_chip *chip,
                for (i = policy->end[n]; i < end; i++) {
                        const struct tpm2_policy_cmd *cmd = &policy->cmds[i];

+                       /* The TPM enforces PolicyCommandCode only at Unseal. */
+                       if (cmd->code == TPM2_CC_POLICY_COMMAND_CODE &&
+                           get_unaligned_be32(cmd->params) != TPM2_CC_UNSEAL) {
+                               rc = -EPERM;
+                               break;
+                       }
                        rc = tpm2_policy_assert(chip, policy, handle, cmd);
                        if (tpm2_policy_mismatch(cmd->code, rc))
                                break;

Also, kselftest reported issues have been fixed but I'll spare you
from diff as it is much less important.

Br, Jarkko
