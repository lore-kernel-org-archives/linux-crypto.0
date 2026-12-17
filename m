Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551614;
	b=wOQqTuYv0pXlVMxnTzQ2LV5C9wFS00zqn1cZUNOBR8Ji2wXhbCq+HcoHGoip5yoS6RJ7
	 U77g7dpLXBwawXn+QxGDY/3z6491ey67Z6eZ2upv3yqsJKimziPLvSE016xQTQ6p7lxvA
	 Up0cLuiSqT1PsbyEphuU4okQP81Q4ogV7PrX/alpxxu5+gt5q7B4t5xTRcGdtzfV022/n
	 hqijQ76JUfXpq5XH+K8gvEUSYV2EaCpn2+RMaj79/4zplv30p8St/FnJX60PlEvM1z1cG
	 ys0ZEcRBPhFlbdNcTa36i1GHjO1MiuKaHO0lk5efxKZGQ3b8mS9TvwSJahmF2nEEtew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cDy9DUBnj3vacx9W7pDnJW0ZfvmTZiyFP2OSbUsz6us=;
	b=TJyE/oehKXY811XzUgJuFLApVxLXJKq3l2fmz2y4qrz/lA0soYyNTEMkgvcCs4Sbg3zJ
	 pO80tIEYfPb1YmRljpvacHog2JY3pnqFlp5R+Hurgd5nP/YExdSWn7z8UrWrlJCiiVtXL
	 jWhlkuxtmQEm5aSXMMlpdtoQuqIN266t2GOBVn+tljU44lFYb8TU6Lczyd0mUszk6W4JK
	 zUKz3N6CBQ/jr5f4WCBE+6YDHQ2N4B4vp3KG0+linBj0uEe5UWRCNapqawFa0fzKSOIeX
	 zAp9mVYtkKjLsbjXL1JwuaX4owjs2U/ybmfgMWSpF11imaglI2zCYj64ZD0yUdu5rSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpXnTqKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2A61A606A32D;
	Thu, 17 Dec 2026 23:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpXnTqKl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5B82E1F000DA;
	Thu, 17 Dec 2026 23:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551614;
	bh=cDy9DUBnj3vacx9W7pDnJW0ZfvmTZiyFP2OSbUsz6us=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PpXnTqKls0wDY+OaSnfWCyFJXDQPn+H0WGwPoVbnCu2rf+33wI2UPbXP6A7UNjNV+
	 zuswpsXTicKQulZMe9SqPPbT3IXtNgmLkww96hPaEeVj1tNM7DzkejXBqthVE+07eT
	 dDiy9635cBj+4JZ4cnpBs79yGgjZAYnTVFn+LCPy0dIZLRdFYxAW+tbe3rXo2w2jxh
	 bduffRCC/KGQ0N90GnjnnoyrKNBykBeAOYcphDR94/WoWwj3eqUJk9zqzfF7F1VR5C
	 wN/XICRr2jF1/uCACM9U/Kiwfopvcuk/nLSXkn3rp+9kKOcmTzH03Amdry6n/HrJLT
	 8LH+yzdgoULFw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 36/38] docs: trusted-encrypted: Document TPMKey fields and hierarchy parents
Date: Fri, 18 Dec 2026 01:51:04 +0200
Message-ID: <20261217235106.2732079-37-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TPM usage examples assume a persistent parent. Show how to seal and
reload a key under the owner hierarchy instead. List the optional TPMKey
fields, authorization requirements and unsupported forms.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 .../security/keys/trusted-encrypted.rst       | 30 +++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index f238eaf1af14..e54a57f5ad09 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -247,8 +247,8 @@ TPM 1.2: By default, trusted keys are sealed under the SRK, which has the
 default authorization value (20 bytes of 0s).  This can be set at takeownership
 time with the TrouSerS utility: "tpm_takeownership -u -z".
 
-TPM 2.0: The user must first create a storage key and make it persistent, so the
-key is available after reboot. This can be done using the following commands.
+TPM 2.0: Use a hierarchy handle as described in `TPM 2.0 ASN.1 Key Format`_
+or make a storage key persistent so it remains available after reboot.
 
 With the IBM TSS 2 stack::
 
@@ -560,6 +560,11 @@ The TPM 2.0 trusted key backend stores sealed data in a TPMKey structure::
     TPMKey ::= SEQUENCE {
         type		OBJECT IDENTIFIER
         emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL
+        policy		[1] EXPLICIT SEQUENCE OF TPMPolicy OPTIONAL
+        secret		[2] EXPLICIT OCTET STRING OPTIONAL
+        authPolicy	[3] EXPLICIT SEQUENCE OF TPMAuthPolicy OPTIONAL
+        description	[4] EXPLICIT UTF8String OPTIONAL
+        rsaParent	[5] EXPLICIT BOOLEAN OPTIONAL
         parent		INTEGER
         pubkey		OCTET STRING
         privkey		OCTET STRING
@@ -576,13 +581,20 @@ Trusted keys accept only sealed data. When sealing, the kernel sets
 omits the field otherwise. Userspace can use this hint to decide whether
 to prompt for a password. The kernel ignores it when loading the key.
 
-parent represents the parent key handle, either in the 0x81 MSO space,
-like 0x81000001 for the RSA primary storage key.  Userspace programmes
-also support specifying the primary handle in the 0x40 MSO space.  If
-this happens the Elliptic Curve variant of the primary key using the
-TCG defined template will be generated on the fly into a volatile
-object and used as the parent.  The current kernel code only supports
-the 0x81 MSO form.
+``parent`` can name an existing storage key (for example, ``0x81000001``)
+or a hierarchy: owner (``0x40000001``), endorsement (``0x4000000b``) or
+platform (``0x4000000c``). Using a hierarchy requires ``CAP_SYS_ADMIN``
+and empty hierarchy authorization. Leave ``keyauth=`` at its all-zero
+default. For example, to use the owner hierarchy::
+
+    id=$(keyctl add trusted disk "new 32 keyhandle=40000001" @s)
+    blob=$(keyctl print "$id")
+    keyctl unlink "$id" @s
+    keyctl add trusted disk "load $blob" @s
+
+The kernel creates a transient ECC P-256 storage primary with empty
+authorization from the TCG H-2 template and flushes it after use. It does
+not create RSA primaries (``rsaParent``) or import keys (``secret``).
 
 ``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
 and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
-- 
2.47.3

