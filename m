Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838735;
	b=kVfoEF14teTUppBbjO0TP+FELFsvWp+SYy3T72GZNO3lrElCqwwvGJUl+4uAFlRroxLO
	 tnWuCMtnQDtzEEGzIBO+D8ptJRk5R6RyqkLjSq8mFPN5XTEuP4xkn8pkC1tgIdMmT1DEq
	 8X8b6Yk/lF9NNo7BlC2JRGDzovllOmKZBcVrlpYlYFtasdZHNFOVr9zYAu0qIiOAwJfCu
	 r6Z/qFU56/uAOQpMdbWDqQ2ILp0BmqbCzg69y5TMSC5+FVTgZvtPJDfx6rsTk4cgJV53C
	 yO11mbXyp15CENXO2wOSZkiK93fYXo4IgXNlQ1Uiu2zDkpOimRbV4hudFcHnSijWQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8sEVAOfFX5uC9WqxXrgteUe047OXIZ9NYwMpSySGUsI=;
	b=VsUQFCrAAPcJMiBLeXzMLvHkZd/U3gUt6im6oADyUPTgUQrhlvuJtsG/i2mObYrsWJHz
	 NyAqLLD428LkzJ+HBGypjCKMjuhqtURIJc1yeNJECWyt3T7prLMkZtpPGCx4vCOopr5GN
	 7vPZh+C5ihvc2GOk04HZb/46mTPitUJtfeibdIRB2/090GE2M1f4XzGeTkbfPPRHwlUe0
	 X9ywU1aJ9Z6RirHCBy6OXvgPoXVI+xm4T5nCzi2BhPW1tI8SWfOqh0KrsGPtPKovs0iZ5
	 2Xbu/X01gTWJEpVGPDVlr7RkS4U+28PNmAh94syAo3aA6e9pBDDW5lTMrE7QP7kFgTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpqIDyzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 28B40606A337;
	Mon, 21 Dec 2026 07:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpqIDyzX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 79B371F000DA;
	Mon, 21 Dec 2026 07:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838735;
	bh=8sEVAOfFX5uC9WqxXrgteUe047OXIZ9NYwMpSySGUsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RpqIDyzXipAHiezGNJvdjPJZuDFJmjUHZtGeKgwGwkYOGQFf6jpxvfl0kn/Ws2J3v
	 iWAUzrQ8oITrsdUy/yCGyJp7Bc5LWN6QmVdBL6D0yRdOQiopTRlGxlIGA+yJb+InOQ
	 gvwWNpDcz4qi3ZTtgdEe68XMZAneZjbk7+REf31uFyBPf2ueh18sexjVoolQlSabTm
	 QmjAwtwjbWjB4cp4GNMpWrKicl9kptIwaY7omKqz9WwVHInXOr7hsdOFTuHufjpeQE
	 wdxcuwvxlqrN2sqE9rlhCpi5X7DRVu+qS2cif6dQZl9NL0vtLAVg/IIN8r2jqlnSLf
	 jL+WbyuTAr8og==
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
	stable@vger.kernel.org
Subject: [PATCH v4 02/17] tpm: Flush each handle once on TPM space errors
Date: Mon, 21 Dec 2026 09:38:25 +0200
Message-ID: <20261221073841.3407880-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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

The session load and save loops flush the workspace on errors, and
tpm2_prepare_space() and tpm2_commit_space() flush it again. If a
session loads under an unexpected handle, neither flush covers it
unless the handle is already in the session table.

Leave workspace cleanup to the callers. On a handle mismatch, keep
the original handle in the table and flush the returned handle only
if it is not already tracked there.

Cc: stable@vger.kernel.org
Fixes: 4d57856a21ed ("tpm2: add session handle context saving and restoring to the space code")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index dd37182727c7..3ad0ae7a4363 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -194,13 +194,17 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			space->session_tbl[i] = 0;
 			continue;
 		}
-		if (rc) {
-			tpm2_flush_space(chip);
+		if (rc)
 			return rc;
-		}
 		if (handle != space->session_tbl[i]) {
+			unsigned int j;
+
 			dev_warn(&chip->dev, "session restored to wrong handle\n");
-			tpm2_flush_space(chip);
+			for (j = 0; j < ARRAY_SIZE(space->session_tbl); j++)
+				if (space->session_tbl[j] == handle)
+					break;
+			if (j == ARRAY_SIZE(space->session_tbl))
+				tpm2_flush_context(chip, handle);
 			return -EFAULT;
 		}
 	}
@@ -506,13 +510,10 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		rc = tpm2_save_context(chip, space->session_tbl[i],
 				       space->session_buf, space->buf_size,
 				       &offset);
-		if (rc == -ENOENT) {
-			/* handle error saving session, just forget it */
+		if (rc == -ENOENT)
 			space->session_tbl[i] = 0;
-		} else if (rc < 0) {
-			tpm2_flush_space(chip);
+		else if (rc)
 			return rc;
-		}
 	}
 
 	return 0;
-- 
2.47.3

