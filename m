Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729142;
	b=f1smpaTt2RhrheVVAx8ReKBasHe4sInqKtudCRSwdMU0KyihMWIxOt58+rQ8jCFczAw3
	 fL0UZDPz2iUAOmmdbGTIAgnXVS+D/wnzL7NeWkmOSazQ6t/5zVfb26vWVg0gfkfJM9GCv
	 SsAw3wg+6YLQAz6BfbjfnLAY9fVEmKF9MLrK3r0eXnJP4/thx1OX1P9lJdAHTAqDjw64f
	 fcVCiaDwdvor1SI7ylXxTkUgpIuPz/aDaPqvH5/fq07fVGK1UH+jb2oDC4UwEkoa7KXAT
	 pZX12bp3nu123iGI8mVfUWF1gkjhnjYrilr3EHdW+SV/QIKkxZojRH4THm5+GR1NboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	b=aeZxQ4QDfVbmLe9PUlc/N7yGlzOZ5ovjj3yjfPC6u8aoObkqrJXrjATEyEf5aE32pyUy
	 6HD3cvFLiXsqs/yRwc/bTqqOx+2mqghguJj1JUR4nxBQnDLK1L+OxKw4fgTaFTuhZZriC
	 q9wfXvbsrxvWDjLloDJ8n2mS1Z9fLZn5ge+zKiGpc3dCorPKF5PgtN53fsTy3QxIFvTOr
	 61gcXt9hqyFlN0nNdSiY7aVXFuuzxx3jNfilLVJcy/na3R1HyWDOuMUj0fB2VXZGPTNRd
	 O3yyW1NMHemjmmqAupfsXBn+LjMwti81Q5WmTnhIuOGKTPRwRkysaFJNm4b3XsScZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0pepHMC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5C0EA606A32F;
	Sun, 20 Dec 2026 01:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0pepHMC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4D92D1F000DD;
	Sun, 20 Dec 2026 01:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729141;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U0pepHMC0G3y2d0GdsoL2juv4g/CeAes2b9R8JNiBywgM5YrTunePFBFdzU+KmKwr
	 hCZwVf5IdUcwFtKkOvIaeCLnMbtYxDB/QTr/1KUfDoGFZu63qLcYLSRjgw4gjdwi0E
	 Qe2v9IiWkys9RKp26IeZzJI+Q/q8A7odmGjKkLLfBPxCL3ZRylZF8RYoYE7nZhy9nu
	 64nWPt9vGMRJKiY2Z8eObwpv5QwgdhmKpiPThyp/4se0DHYBLv1JYYbKRxx24rf2Hk
	 K8eDLniZRyIFarMlYcgf3s1fIG5tq2TgYGy1tNJAaWLHbACpNwZGQeptZUpxtz2LPZ
	 lnc8mNjChI6kw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 25/25] MAINTAINERS: Add an entry for the TCG headers
Date: Sun, 20 Dec 2026 03:10:36 +0200
Message-ID: <20261220011037.1461168-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen, Jason Gunthorpe and James
Bottomley as maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f0a130a7472e..0f9839802ae1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27853,6 +27853,16 @@ L:	linux-media@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/media/dvb-frontends/tc90522*
 
+TCG ALGORITHM IDENTIFIERS AND HASH HELPERS
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+M:	Jason Gunthorpe <jgg@ziepe.ca>
+M:	James Bottomley <James.Bottomley@HansenPartnership.com>
+L:	linux-integrity@vger.kernel.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
+F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
+
 TCP LOW PRIORITY MODULE
 M:	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>
 M:	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>
@@ -28941,8 +28951,6 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
-F:	include/linux/tcg.h
-F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
-- 
2.47.3

